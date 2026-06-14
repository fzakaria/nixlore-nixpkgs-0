From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.hatari: 0-unstable-2026-04-20 -> 0-unstable-2026-06-10
Date: Sun, 14 Jun 2026 11:04:21 +0000
Message-ID: <531549.c4701545250@nixpkgs.nixlore.dev>
In-Reply-To: <531549@nixpkgs.nixlore.dev>
References: <531549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531549#issuecomment-4701545250
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531549`
Commit: [`b058f8c07d87d53fc6d36779773d8b53fd5ddb26`](https://github.com/NixOS/nixpkgs/commit/b058f8c07d87d53fc6d36779773d8b53fd5ddb26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b058f8c07d87d53fc6d36779773d8b53fd5ddb26..pull/531549/head))
Merge: [`34f47a2193a7d601f8ade985cee6a769c27d7978`](https://github.com/NixOS/nixpkgs/commit/34f47a2193a7d601f8ade985cee6a769c27d7978)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495597295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xpzxfpvhg21lyj49x03rhq829vmp17yc-retroarch-with-cores-1.22.2 \
  /nix/store/86ggn1cmsz9akxkzfmg24qb4njdhxqn9-libretro-hatari-0-unstable-2026-06-10 \
  /nix/store/i64gwmnglwp4sgr6xd6h53a40aphwsgj-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v27n07pnhj4ikvvhmkw7iykn99a43rjv-retroarch-with-cores-1.22.2 \
  /nix/store/4fn344ys4zg8ybvg9f5vk8r2qsliakrf-libretro-hatari-0-unstable-2026-06-10 \
  /nix/store/175c386mnzvwh1k8yrvkxqs2da9jy3h9-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- libretro.hatari
- retroarch-free
- retroarch-full

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- libretro.hatari
- retroarch-free
- retroarch-full

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
