From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtunnel: 0.0.5 -> 0.0.7
Date: Wed, 21 Oct 2026 02:55:39 +0000
Message-ID: <571303.c6306876071@nixpkgs.nixlore.dev>
In-Reply-To: <571303@nixpkgs.nixlore.dev>
References: <571303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571303#issuecomment-6306876071
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571303`
Commit: [`7dfa67a554cb01ec6c2e05a7ac6d0e6c13b25f79`](https://github.com/NixOS/nixpkgs/commit/7dfa67a554cb01ec6c2e05a7ac6d0e6c13b25f79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dfa67a554cb01ec6c2e05a7ac6d0e6c13b25f79..pull/571303/head))
Merge: [`2b6f092b2efab6c4b4b25dd78094e57f6faf1317`](https://github.com/NixOS/nixpkgs/commit/2b6f092b2efab6c4b4b25dd78094e57f6faf1317)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39535267527/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8x0syfknpz0nhxxzsfwl6nmppgrqijgy-webtunnel-0.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fjavxvkni3snnf87x9s4jzsvxd8dz2c7-webtunnel-0.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3lwkpxwhzvrd2ml0m83arz010879qqy0-webtunnel-0.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- webtunnel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- webtunnel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- webtunnel
