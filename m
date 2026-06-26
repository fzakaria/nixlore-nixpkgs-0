From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ab-download-manager: init at 1.8.7
Date: Fri, 26 Jun 2026 23:20:22 +0000
Message-ID: <510871.c4814053778@nixpkgs.nixlore.dev>
In-Reply-To: <510871@nixpkgs.nixlore.dev>
References: <510871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510871#issuecomment-4814053778
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510871`
Commit: `1cd6c0d9dfd78826feeb47af0fcf80e01ef7b11b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ab-download-manager

logs:
```text
error: hash mismatch in fixed-output derivation '/nix/store/ximv28p5j56dpsmccx0hngswkb1ybmy8-rate_limit.drv':
         specified: sha256-pabuDHtxBIUYVme7tJy+KsZMv98G/f9hmphXF99tlho=
            got:    sha256-V1Xh8CCYvcVrrSHlXgIv7tE72kaz2sxOyI1jSYakZHw=
error: Cannot build '/nix/store/h86623hisg7lvin13kgj0qhv4n6l1y5k-ab-download-manager-deps.drv'.
```
