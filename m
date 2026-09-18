From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.50.2 -> 0.51.0
Date: Fri, 18 Sep 2026 07:50:47 +0000
Message-ID: <564469.c5726953830@nixpkgs.nixlore.dev>
In-Reply-To: <564469@nixpkgs.nixlore.dev>
References: <564469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564469#issuecomment-5726953830
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 564469`
Commit: [`56c639a2912cb3df7bd7aec9799ba732a9f574b8`](https://github.com/NixOS/nixpkgs/commit/56c639a2912cb3df7bd7aec9799ba732a9f574b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56c639a2912cb3df7bd7aec9799ba732a9f574b8..pull/564469/head))
Merge: [`2ef81ffa4ed0dff82cccbf95e64b36b28894ac1d`](https://github.com/NixOS/nixpkgs/commit/2ef81ffa4ed0dff82cccbf95e64b36b28894ac1d)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/35320822409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/fb0hynjhw6mvg9f2xld6y9iibh9vs8l8-httm-0.51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/3fm7r3aq7i5xabqkga4jg8xnv90r41a6-httm-0.51.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/ji7pdc6716vy6v1442ab6ynj5v6l5qii-httm-0.51.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- httm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- httm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- httm
