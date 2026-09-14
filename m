From: "ruiiiijiiiiang" <ruiiiijiiiiang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: fix dangling test chip lifetime
Date: Mon, 14 Sep 2026 21:11:39 +0000
Message-ID: <563332.c5670870381@nixpkgs.nixlore.dev>
In-Reply-To: <563332@nixpkgs.nixlore.dev>
References: <563332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563332#issuecomment-5670870381
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 563332`
Commit: [`45cad503a7a0873ff8fa0542d749b495631808b0`](https://github.com/NixOS/nixpkgs/commit/45cad503a7a0873ff8fa0542d749b495631808b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45cad503a7a0873ff8fa0542d749b495631808b0..pull/563332/head))
Merge: [`e052fb6ff6b6ac57e7c831bac78f16ca838b28c3`](https://github.com/NixOS/nixpkgs/commit/e052fb6ff6b6ac57e7c831bac78f16ca838b28c3)

Logs: https://github.com/ruiiiijiiiiang/nixpkgs-review-gha/actions/runs/34896856603/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- depthcharge-tools
- ubootPythonTools.binman
- vboot-utils

  :white_check_mark: 2 packages built:

- flashrom
- raspberrypi-eeprom

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- depthcharge-tools
- ubootPythonTools.binman
- vboot-utils

  :white_check_mark: 2 packages built:

- flashrom
- raspberrypi-eeprom

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flashrom
