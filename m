From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erigon: 3.8.1 -> 3.8.2
Date: Mon, 30 Nov 2026 22:22:38 +0000
Message-ID: <595636.c7293763009@nixpkgs.nixlore.dev>
In-Reply-To: <595636@nixpkgs.nixlore.dev>
References: <595636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595636#issuecomment-7293763009
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595636`
Commit: [`259f1b623b92a90ec2c4d48bdeef2c6beebd75df`](https://github.com/NixOS/nixpkgs/commit/259f1b623b92a90ec2c4d48bdeef2c6beebd75df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/259f1b623b92a90ec2c4d48bdeef2c6beebd75df..pull/595636/head))
Merge: [`adf219b3b36384d6fe5c41bfb99ba1ab6fa4102a`](https://github.com/NixOS/nixpkgs/commit/adf219b3b36384d6fe5c41bfb99ba1ab6fa4102a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46519562434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/938ps5wkzrj00pfv3l0bba4plpbj8cvm-erigon-3.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnvwilkb60fmagc5i2zgkb8flx32nggw-erigon-3.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- erigon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- erigon

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- erigon
