From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemc: build with the compiler default C++ standard
Date: Thu, 01 Oct 2026 09:18:50 +0000
Message-ID: <568935.c5928476563@nixpkgs.nixlore.dev>
In-Reply-To: <568935@nixpkgs.nixlore.dev>
References: <568935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568935#issuecomment-5928476563
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568935`
Commit: [`7eb4eac6ce4cccaffb5280510b64570a44324543`](https://github.com/NixOS/nixpkgs/commit/7eb4eac6ce4cccaffb5280510b64570a44324543) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7eb4eac6ce4cccaffb5280510b64570a44324543..pull/568935/head))
Merge: [`4d37e69a41202d274b056112c3a757e0bf93f291`](https://github.com/NixOS/nixpkgs/commit/4d37e69a41202d274b056112c3a757e0bf93f291)

Triggered by @carlossless (498906)
Logs: https://github.com/carlossless/nixpkgs-review-gha/actions/runs/36836184097/attempts/1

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
- verilator
- fusesoc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- fusesoc
- hal-hardware-analyzer
- systemc
- verilator
