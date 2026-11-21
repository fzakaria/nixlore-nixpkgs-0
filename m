From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linode-api: remove
Date: Sat, 21 Nov 2026 23:07:53 +0000
Message-ID: <591465.c7070664779@nixpkgs.nixlore.dev>
In-Reply-To: <591465@nixpkgs.nixlore.dev>
References: <591465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591465#issuecomment-7070664779
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux result from nixpkgs-review is fully green. Both Python variants (3.13 and 3.14) were built successfully. In particular, the package metadata check (pname and version) now also passes on Linux.

For context: all six reviews were run locally on x86_64-linux with `nixpkgs-review pr <number>` against the current master. In each case only the changed packages were built, no additional dependent packages. All builds were successful. Together with the aarch64-darwin results already documented, both platforms have now been checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591465`
Commit: `8cdcee0ad44b3118a4e1b57f227158b1f196051c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.linode-api
- python314Packages.linode-api

---

This comment was written by me in German and machine-translated.
