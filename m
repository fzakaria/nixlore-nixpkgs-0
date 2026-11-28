From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolens: 0.3.6 -> 0.4.0
Date: Sat, 28 Nov 2026 03:11:38 +0000
Message-ID: <594396.c7232869294@nixpkgs.nixlore.dev>
In-Reply-To: <594396@nixpkgs.nixlore.dev>
References: <594396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594396#issuecomment-7232869294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594396`
Commit: [`ce8461b40d913dd4cb6909cdbee82308cab95db7`](https://github.com/NixOS/nixpkgs/commit/ce8461b40d913dd4cb6909cdbee82308cab95db7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce8461b40d913dd4cb6909cdbee82308cab95db7..pull/594396/head))
Merge: [`c3be2f4952e5a230887226a2b8427164c11f3fdd`](https://github.com/NixOS/nixpkgs/commit/c3be2f4952e5a230887226a2b8427164c11f3fdd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46100500328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vz3xwmqvnyg2v4clcfzjan8cin7vksfm-protolens-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2wzj440mvcw52h9vwzkmfjl9m6jih4k-protolens-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7d7la19zvssrfqn5hxyy4h4nw579x7g7-protolens-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protolens

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protolens

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protolens
