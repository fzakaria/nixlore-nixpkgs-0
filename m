From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizql: init at 1.7.2
Date: Wed, 21 Oct 2026 01:33:00 +0000
Message-ID: <502041.c6305797905@nixpkgs.nixlore.dev>
In-Reply-To: <502041@nixpkgs.nixlore.dev>
References: <502041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502041#issuecomment-6305797905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 502041`
Commit: [`e6ca16945c3fadfd77b5070922d03f9946c29cce`](https://github.com/NixOS/nixpkgs/commit/e6ca16945c3fadfd77b5070922d03f9946c29cce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6ca16945c3fadfd77b5070922d03f9946c29cce..pull/502041/head))
Merge: [`c01e5c78d2becf7b6c384f2dd18c4354b61691e8`](https://github.com/NixOS/nixpkgs/commit/c01e5c78d2becf7b6c384f2dd18c4354b61691e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39527368501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7z9gxs7nr52dfqyg55jhlcfappn8sf2h-wizql-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/091n67rbw8wij8lm64wk4bpwwym5pyvj-wizql-1.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9m0acznmxcgi0dcqd34kn9ycnpsyhwg-wizql-1.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wizql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wizql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wizql
