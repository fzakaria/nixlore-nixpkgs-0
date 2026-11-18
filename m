From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediamtx: 1.21.1 -> 1.22.1
Date: Wed, 18 Nov 2026 19:19:23 +0000
Message-ID: <589956.c6988999431@nixpkgs.nixlore.dev>
In-Reply-To: <589956@nixpkgs.nixlore.dev>
References: <589956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589956#issuecomment-6988999431
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589956`
Commit: [`2b6323033ffa2fd648764ebdb747e9e40f959da8`](https://github.com/NixOS/nixpkgs/commit/2b6323033ffa2fd648764ebdb747e9e40f959da8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b6323033ffa2fd648764ebdb747e9e40f959da8..pull/589956/head))
Merge: [`82347dc8b1e6ec8539621ec535b608b603e32c26`](https://github.com/NixOS/nixpkgs/commit/82347dc8b1e6ec8539621ec535b608b603e32c26)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44374563218/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9d2cg2vxzsf8lc4j7a8rbgj7vbisndk-mediamtx-1.21.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2xwkh3ndalf8zb3dq899f6y0s71i5dh-mediamtx-1.21.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bphrlpgn4ncx67kjrgi2dqg5wc6xn6yr-mediamtx-1.21.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mediamtx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mediamtx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mediamtx
