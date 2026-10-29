From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.11 -> 1.12.0.237
Date: Thu, 29 Oct 2026 18:00:01 +0000
Message-ID: <580611.c6504433696@nixpkgs.nixlore.dev>
In-Reply-To: <580611@nixpkgs.nixlore.dev>
References: <580611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580611#issuecomment-6504433696
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580611`
Commit: [`1967cb7928e6ca5b70c68e9b93a532b12c05e358`](https://github.com/NixOS/nixpkgs/commit/1967cb7928e6ca5b70c68e9b93a532b12c05e358) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1967cb7928e6ca5b70c68e9b93a532b12c05e358..pull/580611/head))
Merge: [`ef3ab0f770aee2ad5d2f53b8c163e4f37f25cc04`](https://github.com/NixOS/nixpkgs/commit/ef3ab0f770aee2ad5d2f53b8c163e4f37f25cc04)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/40925521876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/a49h434xz8x49a82sgb4sczmdnlf677s-rare-1.12.0.237-dist \
  /nix/store/gbfcc4vgxqy7idy29xpgg3a0w6k9fclg-rare-1.12.0.237
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/xwicwyxzg6vdxfzb3kxrwm5m42hsdrks-rare-1.12.0.237-dist \
  /nix/store/hj3385vmh320zjam4j98cmkjj07n5zn7-rare-1.12.0.237
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rare

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rare

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
