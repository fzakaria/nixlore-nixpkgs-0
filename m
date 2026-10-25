From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Sun, 25 Oct 2026 12:52:49 +0000
Message-ID: <525313.c6397880803@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-6397880803
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Expected as I removed the separate Darwin sandbox build fixes

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 525313`
Commit: [`71a06f539ce44f6e25860bc9cc54f09fa2d85650`](https://github.com/NixOS/nixpkgs/commit/71a06f539ce44f6e25860bc9cc54f09fa2d85650) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71a06f539ce44f6e25860bc9cc54f09fa2d85650..pull/525313/head))
Merge: [`bbd264a8363218d604ec2a95ce48ddf2e96fa79b`](https://github.com/NixOS/nixpkgs/commit/bbd264a8363218d604ec2a95ce48ddf2e96fa79b)

Logs: https://github.com/4evy/nixpkgs-review-gha/actions/runs/40192549784/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.sleighdevtools
- ghidra-extensions.kaiju
- ghidra-extensions.ghidra-delinker-extension

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.kaiju
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.lightkeeper
- ghidra-extensions.sleighdevtools
- ghidra-extensions.reva
- ghidra-extensions.ghidra-delinker-extension

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 11 packages failed to build:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.sleighdevtools
