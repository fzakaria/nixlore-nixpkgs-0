From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ppx=5Fimport:_1.11.0_=E2=86=92_1.?= =?utf-8?q?12.0?=
Date: Wed, 15 Oct 2025 13:56:53 +0000
Message-ID: <451886.c3406578498@nixpkgs.nixlore.dev>
In-Reply-To: <451886@nixpkgs.nixlore.dev>
References: <451886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451886#issuecomment-3406578498
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451886`
Commit: [`0ffff40447f2a91ec6bb146d37a0b68c77713de8`](https://github.com/NixOS/nixpkgs/commit/0ffff40447f2a91ec6bb146d37a0b68c77713de8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ffff40447f2a91ec6bb146d37a0b68c77713de8..pull/451886/head))
Merge: [`f6d78fda27a1a647182aa2ba2e06863629ef430f`](https://github.com/NixOS/nixpkgs/commit/f6d78fda27a1a647182aa2ba2e06863629ef430f)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18527717687

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- framac
- satyrographos

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- framac
- satyrographos

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- framac
- satyrographos

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- framac

  :white_check_mark: 1 package built:

- satyrographos

---

Error logs: `aarch64-darwin`

framac
<pre>Done: 99% (15857/15889, 32 left) (jobs: 3)

Done: 99% (15859/15889, 30 left) (jobs: 3)

Done: 99% (15863/15889, 26 left) (jobs: 3)

Done: 99% (15865/15889, 24 left) (jobs: 3)

Done: 99% (15869/15889, 20 left) (jobs: 3)

Done: 99% (15874/15889, 15 left) (jobs: 3)

Done: 99% (15876/15889, 13 left) (jobs: 3)

Done: 99% (15883/15889, 6 left) (jobs: 2)

Done: 99% (15886/15889, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/6kd9yc0in2drfba10c3s1nl3ash931y2-frama-c-31.0
 Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1</pre>
