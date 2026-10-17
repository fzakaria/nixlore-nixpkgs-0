From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.1.1
Date: Sat, 17 Oct 2026 13:24:24 +0000
Message-ID: <575046.c6234408080@nixpkgs.nixlore.dev>
In-Reply-To: <575046@nixpkgs.nixlore.dev>
References: <575046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575046#issuecomment-6234408080
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575046`
Commit: `f112dad0843e73614d5031069e01c60d05e7e9b0`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.wgpu
- python314Packages.wgpu

  ✅ 3 packages built:

- python313Packages.rendercanvas
- python314Packages.rendercanvas
- wgpu-native

---

python313Packages.wgpu
<pre>FAILED tests/test_wgpu_native_buffer.py::test_buffer_read_no_copy - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[4] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[11] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[20] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[22] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[10000] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error1 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error2 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error3 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error4 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_validate_shader_error1 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_validate_shader_error2 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_create_query_set - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_create_query_buffer - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_compute_timestamps - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_render_timestamps - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_compute_timestamps_inside_passes - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_render_timestamps_inside_passes - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_texture.py::test_16bit_norm - RuntimeError: Request adapter failed (3): Validation Error
====== 31 failed, 70 passed, 46 skipped, 1 deselected, 1 warning in 6.36s ======</pre>

python314Packages.wgpu
<pre>FAILED tests/test_wgpu_native_buffer.py::test_buffer_read_no_copy - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[4] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[11] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[20] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[22] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_buffer.py::test_create_buffer_with_data[10000] - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error1 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error2 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error3 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_parse_shader_error4 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_validate_shader_error1 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_errors.py::test_validate_shader_error2 - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_create_query_set - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_create_query_buffer - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_compute_timestamps - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_render_timestamps - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_compute_timestamps_inside_passes - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_query_set.py::test_render_timestamps_inside_passes - RuntimeError: Request adapter failed (3): Validation Error
FAILED tests/test_wgpu_native_texture.py::test_16bit_norm - RuntimeError: Request adapter failed (3): Validation Error
====== 31 failed, 70 passed, 46 skipped, 1 deselected, 1 warning in 6.58s ======</pre>
