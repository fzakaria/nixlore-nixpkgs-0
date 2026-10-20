From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdict: 1.0.6 -> 1.0.7
Date: Tue, 20 Oct 2026 06:06:43 +0000
Message-ID: <574529.c6284583846@nixpkgs.nixlore.dev>
In-Reply-To: <574529@nixpkgs.nixlore.dev>
References: <574529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574529#issuecomment-6284583846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574529`
Commit: [`63b20e5ade9b87ff6728a91db681115f2964eb87`](https://github.com/NixOS/nixpkgs/commit/63b20e5ade9b87ff6728a91db681115f2964eb87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63b20e5ade9b87ff6728a91db681115f2964eb87..pull/574529/head))
Merge: [`66905e3816bee6b2983f60f3c193e0d4b03e7b86`](https://github.com/NixOS/nixpkgs/commit/66905e3816bee6b2983f60f3c193e0d4b03e7b86)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39378054210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ik5k0d44gwxfv8zv0241vczfkv7ggbij-libdict-1.0.7 \
  /nix/store/ik18il5rmxx8dpa2jwj95cvdq4v6pich-bngblaster-0.9.39
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wzm7rdvadkp1znwgc9nyg05b8yh9flf-libdict-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jcgsmncypjpd0xy9mqy1w5qrrmdcsvc-libdict-1.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libdict
- bngblaster

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bngblaster

  :white_check_mark: 1 package built:

- libdict

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libdict
