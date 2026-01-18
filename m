From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprolog: Fix with gcc15 and modernize
Date: Sun, 18 Jan 2026 03:14:18 +0000
Message-ID: <480434.c3764848416@nixpkgs.nixlore.dev>
In-Reply-To: <480434@nixpkgs.nixlore.dev>
References: <480434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480434#issuecomment-3764848416
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480434`
Commit: [`98c791a18b2ea5d4873ef50cd4d41d08987af407`](https://github.com/NixOS/nixpkgs/commit/98c791a18b2ea5d4873ef50cd4d41d08987af407) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98c791a18b2ea5d4873ef50cd4d41d08987af407..pull/480434/head))
Merge: [`ee8b6f6589cd2551c2046fa46244a5c096caad8f`](https://github.com/NixOS/nixpkgs/commit/ee8b6f6589cd2551c2046fa46244a5c096caad8f)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/21104983384

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gprolog
- profetch

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gprolog
- profetch

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- gprolog
- profetch

---

Error logs: `x86_64-darwin`

gprolog
<pre>test 23: call_c()+move_ret X()...
test 23  OK
test 24: call_c()+move_ret Y()...
test 24  OK
test 25: call_c()+move_ret FL()...
test 25  OK
test 26: call_c()+move_ret FD()...
test 26  OK
test 27: call_c()+switch_ret...
test 27  OK
MA checks succeeded
make[1]: Leaving directory &#x27;/nix/build/nix-11071-2749545267/gprolog-1.5.0/src/Ma2Asm&#x27;
make[1]: Entering directory &#x27;/nix/build/nix-11071-2749545267/gprolog-1.5.0/src/Pl2Wam&#x27;
Bootstrap Prolog Compiler OK
make[1]: Leaving directory &#x27;/nix/build/nix-11071-2749545267/gprolog-1.5.0/src/Pl2Wam&#x27;
make[1]: Entering directory &#x27;/nix/build/nix-11071-2749545267/gprolog-1.5.0/src/BipsPl&#x27;
/nix/build/nix-11071-2749545267/make.log
make[1]: *** [Makefile:183: check] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-11071-2749545267/gprolog-1.5.0/src/BipsPl&#x27;
make: *** [Makefile:157: check] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- gprolog
- profetch
