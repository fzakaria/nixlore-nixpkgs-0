From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-posthocs: 0.17.1 -> 0.18.0
Date: Mon, 16 Nov 2026 21:27:53 +0000
Message-ID: <589126.c6929912225@nixpkgs.nixlore.dev>
In-Reply-To: <589126@nixpkgs.nixlore.dev>
References: <589126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589126#issuecomment-6929912225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589126`
Commit: [`0ee4b505e79f2844d898715ca18d6b17a3e6c3d4`](https://github.com/NixOS/nixpkgs/commit/0ee4b505e79f2844d898715ca18d6b17a3e6c3d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ee4b505e79f2844d898715ca18d6b17a3e6c3d4..pull/589126/head))
Merge: [`73b2285d478446b241089f8eae5b3ab888a678ac`](https://github.com/NixOS/nixpkgs/commit/73b2285d478446b241089f8eae5b3ab888a678ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955875354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j942kg881cdz4lgqk0cjclhh67796zz0-python3.14-scikit-posthocs-0.18.0 \
  /nix/store/w2sf999abgv0ip3b6xaz16m4qwnjgi6g-python3.13-scikit-posthocs-0.18.0-dist \
  /nix/store/4w629r0kg1wknc8y4fkzrnngr8yqp38h-python3.14-scikit-posthocs-0.18.0-dist \
  /nix/store/bs023gx2q0zf1mj547cpyx24lrpb2j4g-python3.13-scikit-posthocs-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4r04im02b81ywm2kc99ghm7kr7qlxixr-python3.13-scikit-posthocs-0.18.0-dist \
  /nix/store/vqczdcxa45xd6mjywdz610xl1gj83y24-python3.14-scikit-posthocs-0.18.0 \
  /nix/store/5c35fxnrc9nk9alspr5zlmx2i52206mf-python3.14-scikit-posthocs-0.18.0-dist \
  /nix/store/xjcw64bkjajcm4fkrbmx84x0xmcnnnng-python3.13-scikit-posthocs-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0ms3kgybg92p8df2fzly24c4j4ipw12-python3.13-scikit-posthocs-0.18.0-dist \
  /nix/store/6sk3i6gxqhxhngnn2zv9fa655zdvhx4z-python3.13-scikit-posthocs-0.18.0 \
  /nix/store/fyybc8x2mslp9qy0wl28qabz1174hd0v-python3.14-scikit-posthocs-0.18.0 \
  /nix/store/7l325216wwqd355vl2s1w6sd7988i6rl-python3.14-scikit-posthocs-0.18.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.scikit-posthocs
- python314Packages.scikit-posthocs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.scikit-posthocs
- python313Packages.scikit-posthocs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.scikit-posthocs
- python314Packages.scikit-posthocs
