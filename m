From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinygo: fix build id flag override, enable structuredAttrs
Date: Sun, 01 Nov 2026 19:29:02 +0000
Message-ID: <581881.c6562776673@nixpkgs.nixlore.dev>
In-Reply-To: <581881@nixpkgs.nixlore.dev>
References: <581881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581881#issuecomment-6562776673
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 581881`
Commit: [`f63cf85adda95da4e9a5c163cddd5ab08e25bdf1`](https://github.com/NixOS/nixpkgs/commit/f63cf85adda95da4e9a5c163cddd5ab08e25bdf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f63cf85adda95da4e9a5c163cddd5ab08e25bdf1..pull/581881/head))
Merge: [`9c636c3e8eb292de9c42653fe7d7e2d31d5cf893`](https://github.com/NixOS/nixpkgs/commit/9c636c3e8eb292de9c42653fe7d7e2d31d5cf893)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/41339670945/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/pzavj99s3kp5ypacr44wqj67nzdd8ph5-tinygo-0.43.0 \
  /nix/store/6lxydmvqkv39pir25s8kxb8facz6bq0k-go-away-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/81p467m6ky8gcgibjb1wz44cj35lzqli-tinygo-0.43.0 \
  /nix/store/8zfbcv9di08vd70696igfkxwhnf882cx-go-away-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/vbh498yvs8z9jik4avffcmn1hysqnibx-go-away-0.7.0 \
  /nix/store/xhvn1kp6dlbjwllc86v3k70h91b8dj35-tinygo-0.43.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- tinygo
- go-away

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- tinygo
- go-away

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- go-away
- tinygo
