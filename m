From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.freetype2: define bundled zlib Byte on Darwin
Date: Sat, 21 Nov 2026 14:03:51 +0000
Message-ID: <584658.c7063792079@nixpkgs.nixlore.dev>
In-Reply-To: <584658@nixpkgs.nixlore.dev>
References: <584658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584658#issuecomment-7063792079
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `aarch64-darwin` (Mac mini M6), current commit `26c4c2f8`.

I ran `nixpkgs-review pr 584658` against the current revision, including the change to use zlib from nixpkgs instead of the bundled copy.

Successfully built (7):

* `haskellPackages.freetype2`
* `aztecs-gl-text`
* `brillo`
* `brillo-algorithms`
* `brillo-export`
* `brillo-juicy`
* `brillo-rendering`

Skipped (16):

16 packages were skipped because they are marked as broken, including `FreeTypeGL`, `free-game`, `gelatin-freetype2`, `harfbuzz-pure` and `typograffiti`. These are pre-existing broken packages and unrelated to this PR.

No build failures occurred.

This confirms that using zlib from nixpkgs, as suggested by @sternenseemann, works on Darwin as well.

LGTM on aarch64-darwin!

The full `nixpkgs-review` report is attached below.

Claude Code (Claude Opus 5.5) assisted with the review build. I reviewed the results myself.

nixpkgs-review report
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584658`
Commit: `26c4c2f8f5c8183e458948ff6407d1756b50677e`

---
### `aarch64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- haskellPackages.FreeTypeGL
- haskellPackages.Monaris
- haskellPackages.Mondrian
- haskellPackages.apecs-brillo
- haskellPackages.audiovisual
- haskellPackages.balkon
- haskellPackages.brillo-examples
- haskellPackages.call
- haskellPackages.cattrap
- haskellPackages.fontconfig-pure
- haskellPackages.free-game
- haskellPackages.freetype-simple
- haskellPackages.gelatin-freetype2
- haskellPackages.harfbuzz-pure
- haskellPackages.rhythm-game-tutorial
- haskellPackages.typograffiti

  :white_check_mark: 7 packages built:

- haskellPackages.aztecs-gl-text
- haskellPackages.brillo
- haskellPackages.brillo-algorithms
- haskellPackages.brillo-export
- haskellPackages.brillo-juicy
- haskellPackages.brillo-rendering
- haskellPackages.freetype2
