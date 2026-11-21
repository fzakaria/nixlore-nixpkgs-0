From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow-jpls: fix tests with Pillow 13
Date: Sat, 21 Nov 2026 23:08:00 +0000
Message-ID: <591467.c7070666173@nixpkgs.nixlore.dev>
In-Reply-To: <591467@nixpkgs.nixlore.dev>
References: <591467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591467#issuecomment-7070666173
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux result from nixpkgs-review is fully green as well. Both variants for Python 3.13 and 3.14 were built successfully, without any failed or skipped builds.

For context: all six reviews were run locally on x86_64-linux with `nixpkgs-review pr <number>` against the current master. In each case only the changed packages were built, no additional dependent packages. All builds were successful. Together with the aarch64-darwin results already documented, both platforms have now been checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591467`
Commit: `b83c07b065e4b01ab8c8bdb69a194a21b3864324`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pillow-jpls
- python314Packages.pillow-jpls

---

This comment was written by me in German and machine-translated.
