From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.14.0 -> 0.14.1
Date: Fri, 23 Oct 2026 05:57:11 +0000
Message-ID: <577428.r5624484019@nixpkgs.nixlore.dev>
In-Reply-To: <577428@nixpkgs.nixlore.dev>
References: <577428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577428#pullrequestreview-5624484019
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The [release notes](https://github.com/Nitrokey/pynitrokey/releases/tag/v0.14.1) say it contains "updates the bundled root certificates to remove the compromised emSign certificate", but it only affects the poetry.lock file, which we dont't use for building.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577428`
Commit: `b9eba1d860c03feb206f364c526e3bb222bd9061`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- pynitrokey
- python313Packages.pynitrokey
- python314Packages.pynitrokey

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
