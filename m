From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: fix unreproducibility
Date: Fri, 13 Nov 2026 10:12:04 +0000
Message-ID: <587592.c6850016119@nixpkgs.nixlore.dev>
In-Reply-To: <587592@nixpkgs.nixlore.dev>
References: <587592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587592#issuecomment-6850016119
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587592`
Commit: [`476d9ebe3c4af37fbce46699f92a7224d24d0c00`](https://github.com/NixOS/nixpkgs/commit/476d9ebe3c4af37fbce46699f92a7224d24d0c00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/476d9ebe3c4af37fbce46699f92a7224d24d0c00..pull/587592/head))
Merge: [`e0f3c730718398988e2f1b809b8ac1dfa3e43385`](https://github.com/NixOS/nixpkgs/commit/e0f3c730718398988e2f1b809b8ac1dfa3e43385)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/43406445493/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/jm85cri3ph6qws0nb61hyv5hfi1yixh1-taskspooler-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/hlz1cfkdlz459p3594x89jzkw5yx8xa1-taskspooler-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/rkpsb5a2g4ynpmpkkhgpy29fmlfbqcdy-taskspooler-1.0.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- taskspooler

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- taskspooler

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- taskspooler
