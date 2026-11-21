From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp-remotes: 1.3.0 -> 1.4.0
Date: Sat, 21 Nov 2026 23:07:44 +0000
Message-ID: <591462.c7070663108@nixpkgs.nixlore.dev>
In-Reply-To: <591462@nixpkgs.nixlore.dev>
References: <591462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591462#issuecomment-7070663108
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux result from nixpkgs-review is fully green as well. Both variants for Python 3.13 and 3.14 were built successfully. The tests also pass on Linux with the relaxed flit-core.

For context: all six reviews were run locally on x86_64-linux with `nixpkgs-review pr <number>` against the current master. In each case only the changed packages were built, no additional dependent packages. All builds were successful. Together with the aarch64-darwin results already documented, both platforms have now been checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591462`
Commit: `1393815394f5474c1ca5cf11a634c93d4facd5b1`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.aiohttp-remotes
- python314Packages.aiohttp-remotes

---

This comment was written by me in German and machine-translated.
