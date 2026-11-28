const Interval = @import("./Interval.zig");
const vec3 = @import("core/vec3.zig");

const Point3 = vec3.Point3;

const AABB = @This();

x: Interval,
y: Interval,
z: Interval,

pub fn init(a: Point3, b: Point3) AABB {
    return .{
        .x = if (a[0] < b[0])
            .{ .min = a[0], .max = b[0] }
        else
            .{ .min = b[0], .max = a[0] },
        .y = if (a[1] < b[1])
            .{ .min = a[1], .max = b[1] }
        else
            .{ .min = b[1], .max = a[1] },
        .z = if (a[2] < b[2])
            .{ .min = a[2], .max = b[2] }
        else
            .{ .min = b[2], .max = a[2] },
    };
}
