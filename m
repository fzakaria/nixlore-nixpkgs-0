From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azahar: 2122.1 -> 2123.1
Date: Wed, 20 Aug 2025 16:13:41 +0000
Message-ID: <434282.c3207038065@nixpkgs.nixlore.dev>
In-Reply-To: <434282@nixpkgs.nixlore.dev>
References: <434282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434282#issuecomment-3207038065
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434282`

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/17103507416

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azahar

---

Error logs: `x86_64-darwin`

azahar
<pre>[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_misc.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_mode_setting.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_non_uniform.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_primitives.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_ray_query.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_ray_tracing.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_ray_tracing_reorder.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_scopes.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_small_type_uses.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_tensor_layout.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_type.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_invalid_type.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/basic_block.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/construct.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/function.cpp.o
[ 27%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/instruction.cpp.o
[ 27%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validation_state.cpp.o
[ 27%] Linking CXX static library libSPIRV-Tools.a
[ 27%] Built target SPIRV-Tools-static
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azahar

---

Error logs: `aarch64-darwin`

azahar
<pre>[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_misc.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_mode_setting.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_non_uniform.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_primitives.cpp.o
[ 25%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_ray_query.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_ray_tracing.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_ray_tracing_reorder.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_scopes.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_small_type_uses.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_tensor_layout.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_type.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_invalid_type.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/basic_block.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/construct.cpp.o
[ 26%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/function.cpp.o
[ 27%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/instruction.cpp.o
[ 27%] Building CXX object externals/spirv-tools/source/CMakeFiles/SPIRV-Tools-static.dir/val/validation_state.cpp.o
[ 27%] Linking CXX static library libSPIRV-Tools.a
[ 27%] Built target SPIRV-Tools-static
make: *** [Makefile:146: all] Error 2</pre>
