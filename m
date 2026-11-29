From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] wrangler: 4.156.0 -> 4.168.0
Date: Sun, 29 Nov 2026 03:23:35 +0000
Message-ID: <594856.c7250020029@nixpkgs.nixlore.dev>
In-Reply-To: <594856@nixpkgs.nixlore.dev>
References: <594856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594856#issuecomment-7250020029
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594856`
Commit: [`1fc1d247317a7ca98713ba2de617199fba8b09a4`](https://github.com/NixOS/nixpkgs/commit/1fc1d247317a7ca98713ba2de617199fba8b09a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fc1d247317a7ca98713ba2de617199fba8b09a4..pull/594856/head))
Merge: [`5a8c90aa32bf8f2eb4857fc97ad035eba4839772`](https://github.com/NixOS/nixpkgs/commit/5a8c90aa32bf8f2eb4857fc97ad035eba4839772)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/46218748081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/0yyby4avc57drim2p2g4dpaairafbivl-wrangler-4.168.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/x9czsrqbmj3ryrjadj7s7ypgli94i64p-wrangler-4.168.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/kmrr1v6qz4hpfkg53j13j1snw3mi0rqg-wrangler-4.168.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- wrangler

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- wrangler

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- wrangler
