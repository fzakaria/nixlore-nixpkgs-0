From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: enable __structuredAttrs
Date: Thu, 08 Oct 2026 04:17:16 +0000
Message-ID: <571136.c6052102848@nixpkgs.nixlore.dev>
In-Reply-To: <571136@nixpkgs.nixlore.dev>
References: <571136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571136#issuecomment-6052102848
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 571136`
Commit: [`06033c8de156d016f4c0a947f3bbbbf09102571d`](https://github.com/NixOS/nixpkgs/commit/06033c8de156d016f4c0a947f3bbbbf09102571d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06033c8de156d016f4c0a947f3bbbbf09102571d..pull/571136/head))
Merge: [`17042abc251eae1466562bafdfc3d3f5b58dab3b`](https://github.com/NixOS/nixpkgs/commit/17042abc251eae1466562bafdfc3d3f5b58dab3b)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/37724920983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/2yljmw6s9913cwjd87qq3ikqfsyb5rfw-cargo-leptos-0.3.10 \
  /nix/store/zpg6mi5z27n3ixrnvmi9ammncq0h4l98-idmail-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/qxjsk6zvf3b5nmz0n5hajhi26zckww39-idmail-1.0.2 \
  /nix/store/z0psw45pc7b01f178mj2zmidi6v3mp45-cargo-leptos-0.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/z1s9hsc02y2mqbgf02mdqsi48847jgp7-cargo-leptos-0.3.10
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- cargo-leptos
- idmail

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cargo-leptos
- idmail

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- idmail
:white_check_mark: 1 package built:

- cargo-leptos
