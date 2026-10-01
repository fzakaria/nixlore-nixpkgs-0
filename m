From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemc: default SC_CPLUSPLUS to C++17 in installed headers
Date: Thu, 01 Oct 2026 23:51:47 +0000
Message-ID: <569106.c5942906080@nixpkgs.nixlore.dev>
In-Reply-To: <569106@nixpkgs.nixlore.dev>
References: <569106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569106#issuecomment-5942906080
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569106`
Commit: [`1e48bc82157a8fe24b0ba3a635056c07d5caad49`](https://github.com/NixOS/nixpkgs/commit/1e48bc82157a8fe24b0ba3a635056c07d5caad49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e48bc82157a8fe24b0ba3a635056c07d5caad49..pull/569106/head))
Merge: [`ba45178e3eacfef1824280d2d4ab36562ad7ecc1`](https://github.com/NixOS/nixpkgs/commit/ba45178e3eacfef1824280d2d4ab36562ad7ecc1)

Triggered by @carlossless (498906)
Logs: https://github.com/carlossless/nixpkgs-review-gha/actions/runs/36903908382/attempts/1

---
### `x86_64-linux`
:x: 2 packages still failing to build (also failed on master):

- veridian
- librelane
:white_check_mark: 4 packages built:

- hal-hardware-analyzer
- systemc
- fusesoc
- verilator

---
### `aarch64-linux`
:x: 2 packages still failing to build (also failed on master):

- veridian
- librelane
:white_check_mark: 4 packages built:

- hal-hardware-analyzer
- systemc
- fusesoc
- verilator

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- fusesoc
- hal-hardware-analyzer
- systemc
- verilator
