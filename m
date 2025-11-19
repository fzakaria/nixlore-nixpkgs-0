From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.22.1 -> 1.23.1
Date: Wed, 19 Nov 2025 03:31:52 +0000
Message-ID: <462421.c3550549940@nixpkgs.nixlore.dev>
In-Reply-To: <462421@nixpkgs.nixlore.dev>
References: <462421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462421#issuecomment-3550549940
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the same hash in GitHub hosted Linux runners.
Could you review https://github.com/NixOS/nixpkgs/pull/463074?
Similar change fixed this problem in another package. https://github.com/NixOS/nixpkgs/pull/457046
```
copying path '/nix/store/2rr6nnzm1k4b3ppk5qlfym8z54ap8jhn-electron-39.2.0' from 'https://cache.nixos.org/'...
error: hash mismatch in fixed-output derivation '/nix/store/v2ifsa1gdr9v2vg4c7bj71dhdb23viws-podman-desktop-pnpm-deps.drv':
         specified: sha256-+TAO3L0dLZqzJ+S3kXQKkjVq7BSBBsdx3SgYNevxVfI=
            got:    sha256-LsMwO13JvHc7sjC6FRrYShFxlK7Vy5kbQsQX6On0uOU=
error: Cannot build '/nix/store/s08bm144rgkzah9ib5h1id4xfp91y0af-podman-desktop-1.23.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m2xxkzmgcx7yi9p30r26flych2crpm27-podman-desktop-1.23.1
error: Cannot build '/nix/store/sydqiaiym0ds8q8kqqz0vpsnpcalmibm-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9slx1hv84744n5vipdwlxmchd1hmyhrm-review-shell
1 package failed to build:
podman-desktop
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462421`
Commit: `e00be6141848405fd70344ff1d46e56747ebb60c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- podman-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- podman-desktop

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop
