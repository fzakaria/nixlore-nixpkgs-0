From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: add intel-graphics-compiler to the ocloc rpath
Date: Thu, 29 Oct 2026 07:09:24 +0000
Message-ID: <580150.c6490354607@nixpkgs.nixlore.dev>
In-Reply-To: <580150@nixpkgs.nixlore.dev>
References: <580150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580150#issuecomment-6490354607
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580150 --extra-nixpkgs-config '{ packageOverrides = pkgs: { unified-memory-framework = pkgs.unified-memory-framework.overrideAttrs { doCheck = false; }; intel-llvm = pkgs.intel-llvm.overrideScope (final: prev: { unwrapped = prev.unwrapped.override { enableManpages = false; }; }); }; }'`
Commit: `17aef22a5388e67326caa70bcd869a6065e4aa8a`

---
### `x86_64-linux`

  ✅ 7 packages built:

- intel-compute-runtime
- oneMath
- onedpl
- generic-sycl-components
- intel-llvm
- intelLlvmStdenv
- blender-oneapi
