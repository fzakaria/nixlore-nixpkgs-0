From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: migrate to typescript 7
Date: Tue, 29 Sep 2026 08:48:38 +0000
Message-ID: <560533.c5886850642@nixpkgs.nixlore.dev>
In-Reply-To: <560533@nixpkgs.nixlore.dev>
References: <560533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560533#issuecomment-5886850642
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 560533`
Commit: [`b51adaaf099ff4d22a09d41c776ec2ead9345f56`](https://github.com/NixOS/nixpkgs/commit/b51adaaf099ff4d22a09d41c776ec2ead9345f56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b51adaaf099ff4d22a09d41c776ec2ead9345f56..pull/560533/head))
Merge: [`0c068ed244cde9e4e719bdb04135c64a8b76b39a`](https://github.com/NixOS/nixpkgs/commit/0c068ed244cde9e4e719bdb04135c64a8b76b39a)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/36544399471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/gj1az5naj8576lwz2mgc5g854220l5q4-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/c04mwb7jp1zy2brkymq0vhh973yl06v1-authentik-2026.5.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- authentik

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- authentik

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
