From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: 0.1.215 -> 0.1.216
Date: Sat, 02 Aug 2025 05:38:10 +0000
Message-ID: <430159.r3080926957@nixpkgs.nixlore.dev>
In-Reply-To: <430159@nixpkgs.nixlore.dev>
References: <430159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430159#pullrequestreview-3080926957
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error log on `x86_64-linux`
```
copying path '/nix/store/nbrif411qgsj1h5r7rlgxxm140aj58dz-stdenv-linux' from 'https://cache.nixos.org/'...
error: hash mismatch in fixed-output derivation '/nix/store/4i7xxd8w2ahc49akizpksyd26nf3p0vi-clock-rs-0.1.216-vendor-staging.drv':
         specified: sha256-JwZsvbkErmjeNi/BLu96cO0bzyMCUqCyCFLnHf2cHYc=
            got:    sha256-7gpD7aAma9Ye7sxqm1wGekcovXxdd11XOMf7fKWZrcA=
copying path '/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0' from 'https://cache.nixos.org/'...
copying path '/nix/store/i19xh91f80g01v4ad3x363g4538z2qx9-rustc-wrapper-1.88.0' from 'https://cache.nixos.org/'...
copying path '/nix/store/kg6psfcz4vjcvv8bpyvw422vrndrcq50-cargo-1.88.0' from 'https://cache.nixos.org/'...
copying path '/nix/store/ci7a9zdzvx2vp6hhmrgci94qpx17mn5a-auditable-cargo-1.88.0' from 'https://cache.nixos.org/'...
error: Cannot build '/nix/store/5b79fh84nf745bdw5xn6cba6vwqpwrik-clock-rs-0.1.216-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xn34dssd5fksrarq8m6ibk75l372hj8m-clock-rs-0.1.216-vendor
error: Cannot build '/nix/store/sqn9q01z0x5ssclr01vfs1by0mz93l24-clock-rs-0.1.216.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/83sx8lvvsdpxwi9xhxl7v8s2y1sld45y-clock-rs-0.1.216
error: Cannot build '/nix/store/iizx2kmfb4jxrxa69yhjyl74idzja0fr-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3510iyk9lawfvr4rkklkh52bnnn6b6iz-review-shell
1 package failed to build:
clock-rs
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430159`
Commit: `a995a83582863a5c677557d810b35bbf9d7d2b09`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- clock-rs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- clock-rs

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- clock-rs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- clock-rs
