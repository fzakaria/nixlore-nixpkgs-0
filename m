From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-tricks: fix pandas 3 compatibility
Date: Sat, 21 Nov 2026 23:08:03 +0000
Message-ID: <591468.c7070666832@nixpkgs.nixlore.dev>
In-Reply-To: <591468@nixpkgs.nixlore.dev>
References: <591468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591468#issuecomment-7070666832
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux review is fully green as well. Both variants for Python 3.13 and 3.14 were built successfully. The pandas 3 issue reported earlier is still limited to the differing column dtype; the values themselves are preserved correctly. The corresponding upstream issue is mverleg/pyjson_tricks#116.

For context: all six reviews were run locally on x86_64-linux with `nixpkgs-review pr <number>` against the current master. In each case only the changed packages were built, no additional dependent packages. All builds were successful. Together with the aarch64-darwin results already documented, both platforms have now been checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591468`
Commit: `23fd5a3e9365e76b23087a49da7fecd1d34741a4`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.json-tricks
- python314Packages.json-tricks

---

This comment was written by me in German and machine-translated.
