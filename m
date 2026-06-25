From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: enable gfx1010 and gfx1012 targets
Date: Thu, 25 Jun 2026 02:42:48 +0000
Message-ID: <535026.c4795359252@nixpkgs.nixlore.dev>
In-Reply-To: <535026@nixpkgs.nixlore.dev>
References: <535026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535026#issuecomment-4795359252
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535026`
Commit: `b7ede3686a749f76136e0eeadad42f1eb6c141ff`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- opensplatWithRocm
- python313Packages.torchWithRocm
- python314Packages.torchWithRocm

---

python313Packages.torchWithRocm
<pre>/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
37 warnings generated when compiling for gfx950.
Job completed: /build/TensorTopK-gfx950-47722e.o
Job completed: /nix/store/lcml06p4lx6i77jb9n05rb0xyy4m2yab-rocm-toolchain/bin/clang-offload-bundler
Job completed: /build/pytorch/build/caffe2/CMakeFiles/torch_hip.dir/__/aten/src/ATen/native/hip/./torch_hip_generated_TensorTopK.hip.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.torchWithRocm
<pre>/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
/build/pytorch/aten/src/ATen/native/hip/TensorTopK.hip:252:17: warning: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning]
37 warnings generated when compiling for gfx950.
Job completed: /build/TensorTopK-gfx950-16baa2.o
Job completed: /nix/store/lcml06p4lx6i77jb9n05rb0xyy4m2yab-rocm-toolchain/bin/clang-offload-bundler
Job completed: /build/pytorch/build/caffe2/CMakeFiles/torch_hip.dir/__/aten/src/ATen/native/hip/./torch_hip_generated_TensorTopK.hip.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
