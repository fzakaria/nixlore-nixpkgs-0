From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaviate: 1.39.2 -> 1.40.7
Date: Fri, 30 Oct 2026 19:05:34 +0000
Message-ID: <563435.c6531275506@nixpkgs.nixlore.dev>
In-Reply-To: <563435@nixpkgs.nixlore.dev>
References: <563435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563435#issuecomment-6531275506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563435`
Commit: [`b0dffc4db52e7649add93fa9c5f80a3942f9bf27`](https://github.com/NixOS/nixpkgs/commit/b0dffc4db52e7649add93fa9c5f80a3942f9bf27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0dffc4db52e7649add93fa9c5f80a3942f9bf27..pull/563435/head))
Merge: [`7e5bbcc853a19400068ab285a97e73f8c43c1c12`](https://github.com/NixOS/nixpkgs/commit/7e5bbcc853a19400068ab285a97e73f8c43c1c12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41111022929/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxjcfbk6mxbqc3dwfikcgd9pyla9z6k3-weaviate-1.40.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zknm0082yx5sanyilj199df3rsfl1qv6-weaviate-1.40.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gklyxx3csviy0cq9bhw1jinyxpf0iz0-weaviate-1.40.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- weaviate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- weaviate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- weaviate
