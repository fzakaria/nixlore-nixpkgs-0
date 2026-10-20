From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valhalla: 3.9.0 -> 3.9.1
Date: Tue, 20 Oct 2026 12:14:32 +0000
Message-ID: <573562.c6290596080@nixpkgs.nixlore.dev>
In-Reply-To: <573562@nixpkgs.nixlore.dev>
References: <573562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573562#issuecomment-6290596080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573562`
Commit: [`a950828a433e6f78dc379e4e2198f567f866e792`](https://github.com/NixOS/nixpkgs/commit/a950828a433e6f78dc379e4e2198f567f866e792) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a950828a433e6f78dc379e4e2198f567f866e792..pull/573562/head))
Merge: [`7199033ff6f21b76d92f29271784128ab89aa7c0`](https://github.com/NixOS/nixpkgs/commit/7199033ff6f21b76d92f29271784128ab89aa7c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39418564645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sj5bl4bxpvh7zaxhq3jfndvv20wd1k8v-valhalla-3.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9vlwdwadjrp6gn2w8wqj9z3ni8ndpz1s-valhalla-3.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4faqvzj5542zdzjzxmzq15p8jpgrqwin-valhalla-3.9.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- osmscout-server

  :white_check_mark: 1 package built:

- valhalla

---
### `aarch64-linux`

  :x: 1 package failed to build:

- osmscout-server

  :white_check_mark: 1 package built:

- valhalla

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- valhalla
