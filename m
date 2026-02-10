From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.11.2 -> 0.11.3
Date: Tue, 10 Feb 2026 22:52:57 +0000
Message-ID: <482883.r3782044262@nixpkgs.nixlore.dev>
In-Reply-To: <482883@nixpkgs.nixlore.dev>
References: <482883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482883#pullrequestreview-3782044262
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nitrokey-fido2-firmware failure is not new, is already failing on [hydra](https://hydra.nixos.org/build/320845799).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482883`
Commit: `51a9e7a2f9ab8d0b74e6ea04b845f22a2dc0d5e4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 4 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
