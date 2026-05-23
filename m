From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2-minimal: fix aarch64-linux build
Date: Sat, 23 May 2026 09:01:04 +0000
Message-ID: <523245.c4524897027@nixpkgs.nixlore.dev>
In-Reply-To: <523245@nixpkgs.nixlore.dev>
References: <523245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523245#issuecomment-4524897027
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523245`
Commit: [`2eb11ad6be0e2ef2be4cb902d2d927bad3775d8b`](https://github.com/NixOS/nixpkgs/commit/2eb11ad6be0e2ef2be4cb902d2d927bad3775d8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eb11ad6be0e2ef2be4cb902d2d927bad3775d8b..pull/523245/head))
Merge: [`a77bc6e53ad8240b1947004f6344f3e29ee75a19`](https://github.com/NixOS/nixpkgs/commit/a77bc6e53ad8240b1947004f6344f3e29ee75a19)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26324364919

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 1 package built:

- acl2-minimal

---

acl2
<pre>   |         (:TYPE-PRESCRIPTION X86-32P))
   | Time:  0.25 seconds (prove: 0.25, print: 0.00, other: 0.00)
   | Prover steps counted:  37381
   | X86-32P-WM32
   |
   | Summary
   | Form:  ( IN-THEORY (DISABLE ...))
   | Rules: NIL
   | Time:  0.00 seconds (prove: 0.00, print: 0.00, other: 0.00)
   | (:NUMBER-OF-ENABLED-RUNES 15866)
   | Exit code from ACL2 is 137
   | x86-state.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/dz1sr70xixnn8l557lvli9vr5ly9ijqi-acl2-8.6/share/acl2/books/models/y86/y86-basic/common/x86-state.lisp

make: *** [/nix/store/dz1sr70xixnn8l557lvli9vr5ly9ijqi-acl2-8.6/share/acl2/books/build/make_cert:116: models/y86/y86-basic/common/x86-state.cert] Error 1
make: *** Waiting for unfinished jobs....
Built /nix/store/dz1sr70xixnn8l557lvli9vr5ly9ijqi-acl2-8.6/share/acl2/books/models/y86/y86-two-level/common/x86-state.cert (51.125s) at 23-May-2026 08:53:55.736
Built /nix/store/dz1sr70xixnn8l557lvli9vr5ly9ijqi-acl2-8.6/share/acl2/books/projects/async/serial-adder/32-bit-serial-adder-old/32-bit-serial-adder.cert (57.946s) at 23-May-2026 08:54:10.859
Built /nix/store/dz1sr70xixnn8l557lvli9vr5ly9ijqi-acl2-8.6/share/acl2/books/projects/filesystems/lofat/lofat-place-file.cert (1151.588s) at 23-May-2026 09:00:28.288</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
