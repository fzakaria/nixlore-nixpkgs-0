From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: 6.0.0 -> 6.1.0
Date: Sun, 29 Nov 2026 03:19:22 +0000
Message-ID: <594686.c7249977349@nixpkgs.nixlore.dev>
In-Reply-To: <594686@nixpkgs.nixlore.dev>
References: <594686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594686#issuecomment-7249977349
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#594686](https://github.com/NixOS/nixpkgs/pull/594686)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594686 --additional-package=ghdl.tests.simple --additional-package=ghdl-llvm.tests.simple --additional-package=ghdl-llvm-jit.tests.simple --additional-package=ghdl-gcc.tests.simple --additional-package=ghdl-mcode.tests.simple`
Commit: [`482c740e99758fd30c39b437c5ce5e2ee87a4a8b`](https://github.com/NixOS/nixpkgs/commit/482c740e99758fd30c39b437c5ce5e2ee87a4a8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/482c740e99758fd30c39b437c5ce5e2ee87a4a8b..pull/594686/head))
Merge: [`d0e5f3661011e6b840316a82046e2a8338161ffe`](https://github.com/NixOS/nixpkgs/commit/d0e5f3661011e6b840316a82046e2a8338161ffe)

Logs: https://github.com/sempiternal-aurora/nixpkgs-review-gha/actions/runs/46217655923/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- ghdl-llvm-jit.tests.simple
- ghdl-llvm.tests.simple
- ghdl.tests.simple (ghdl-mcode.tests.simple)
- ghdl-gcc.tests.simple

  :white_check_mark: 9 packages built:

- ghdl (ghdl-mcode)
- ghdl-llvm
- ghdl-llvm-jit
- ghdl-gcc
- python313Packages.myhdl
- python314Packages.myhdl
- python314Packages.cocotb
- python313Packages.cocotb
- yosys-ghdl

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ghdl-mcode.tests.simple

  :white_check_mark: 3 tests built:

- ghdl-gcc.tests.simple
- ghdl.tests.simple (ghdl-llvm-jit.tests.simple)
- ghdl-llvm.tests.simple

  :white_check_mark: 8 packages built:

- ghdl-gcc
- ghdl (ghdl-llvm-jit)
- ghdl-llvm
- python313Packages.myhdl
- python314Packages.myhdl
- python313Packages.cocotb
- python314Packages.cocotb
- yosys-ghdl

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- ghdl-gcc.tests.simple
- ghdl-mcode.tests.simple

  :white_check_mark: 2 tests built:

- ghdl.tests.simple (ghdl-llvm-jit.tests.simple)
- ghdl-llvm.tests.simple

  :white_check_mark: 5 packages built:

- ghdl (ghdl-llvm-jit)
- ghdl-llvm
- python313Packages.myhdl
- python314Packages.myhdl
- yosys-ghdl
