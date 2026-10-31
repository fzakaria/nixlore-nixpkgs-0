From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.4.22 -> 1.5.10, open62541pp: mark broken
Date: Sat, 31 Oct 2026 17:12:19 +0000
Message-ID: <561440.c6546574878@nixpkgs.nixlore.dev>
In-Reply-To: <561440@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440#issuecomment-6546574878
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and resolved conflict, bumped to new 1.5.10 release.

Another attempt to getting the update finally in.

Instead of marking open62541pp as broken due to the incompatibility with open62541 >= 1.5.0, I switched to use the vendored open62541 by open62541pp.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `c4f612345cc7a94c8d2ce7509cdb73d51c5ecc4c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- open62541
- open62541pp
