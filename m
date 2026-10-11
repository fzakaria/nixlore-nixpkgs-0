From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{mlflow,mlflow-skinny,mlflow-tracing}: 3.16.1 -> 3.17.0
Date: Sun, 11 Oct 2026 20:35:59 +0000
Message-ID: <572945.c6113474378@nixpkgs.nixlore.dev>
In-Reply-To: <572945@nixpkgs.nixlore.dev>
References: <572945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572945#issuecomment-6113474378
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review`

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572945`
Commit: `62185f5f62194e6aa173e184e47d13e6addfc0e3`

---
### `x86_64-linux`

Edit: Here mmcv failed due to oom issue on my machine.

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 11 packages built:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

---

python314Packages.mmcv
<pre>      |                                 ^
/nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/c10/core/AutogradState.h:90:45: warning: default member initializers for bit-fields only available with ‘-std=c++20’ or ‘-std=gnu++20’ [-Wc++20-extensions]
   90 |   bool grad_layout_enforcement_enabled_ : 1 = true;
      |                                             ^
In file included from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/ATen/core/op_registration/infer_schema.h:9,
                 from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/torch/library.h:62,
                 from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/torch/csrc/api/include/torch/types.h:11:
/nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/ATen/core/function_schema.h:230:18: warning: defining ‘c10::FunctionSchema’, which previously failed to be complete in a SFINAE context [-Wsfinae-incomplete=]
  230 | struct TORCH_API FunctionSchema {
      |                  ^~~~~~~~~~~~~~
In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/shared_ptr_base.h:57,
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/shared_ptr.h:53,
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/memory:82,
                 from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/c10/util/Backtrace.h:6,
                 from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:8,
                 from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/ATen/BlasBackend.h:4,
                 from /nix/store/1jsb1k3b63y0f6w0c4z303l2d9bsxw7g-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/include/ATen/Context.h:4:
/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/refwrap.h:227:12: note: here.  Use ‘-Wsfinae-incomplete=2’ for a diagnostic at that point
  227 |     struct _Reference_wrapper_base
      |            ^~~~~~~~~~~~~~~~~~~~~~~</pre>
