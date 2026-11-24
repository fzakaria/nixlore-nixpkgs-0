From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackit-cli: 0.77.2 -> 0.78.0
Date: Tue, 24 Nov 2026 06:06:06 +0000
Message-ID: <592253.c7123583753@nixpkgs.nixlore.dev>
In-Reply-To: <592253@nixpkgs.nixlore.dev>
References: <592253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592253#issuecomment-7123583753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592253`
Commit: [`db335144f8e627d5c4f9bf285736ab05789b33a7`](https://github.com/NixOS/nixpkgs/commit/db335144f8e627d5c4f9bf285736ab05789b33a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db335144f8e627d5c4f9bf285736ab05789b33a7..pull/592253/head))
Merge: [`5bf8d05e741122964d41f9e3c21d21a02432579f`](https://github.com/NixOS/nixpkgs/commit/5bf8d05e741122964d41f9e3c21d21a02432579f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45335408406/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rf9isr8s8j28f6dbm3296n80lw1wpbdk-stackit-cli-0.78.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/286vzxiprcp18dp6w2ggi7wl5s95gqrn-stackit-cli-0.78.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyf3hxcmsjqlj67l83d6zq02k83nf1i1-stackit-cli-0.78.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stackit-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stackit-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stackit-cli
