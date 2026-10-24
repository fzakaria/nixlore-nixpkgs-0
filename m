From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowrap: 1.4.3 -> 1.5.0
Date: Sat, 24 Oct 2026 23:06:13 +0000
Message-ID: <578421.c6390679352@nixpkgs.nixlore.dev>
In-Reply-To: <578421@nixpkgs.nixlore.dev>
References: <578421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578421#issuecomment-6390679352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578421`
Commit: [`fd3a81857a96c59a8fb0bc8030ce0971474eed2a`](https://github.com/NixOS/nixpkgs/commit/fd3a81857a96c59a8fb0bc8030ce0971474eed2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd3a81857a96c59a8fb0bc8030ce0971474eed2a..pull/578421/head))
Merge: [`a27088671c807292163dfa628fb6ce33ee20035e`](https://github.com/NixOS/nixpkgs/commit/a27088671c807292163dfa628fb6ce33ee20035e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139317060/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0v4jjqh1nxlnxjb3y2fadkfvr9lizlr-opencloud-8.1.0 \
  /nix/store/hkk6a3a4ba0f62znx5zg047cd465ab74-opencloud-production-7.2.4 \
  /nix/store/94hnb7qxq32qacfqa91z8929ryvlxhiq-gowrap-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4swhsgfipmvcz85mp4z2ay7g6jkppk15-opencloud-production-7.2.4 \
  /nix/store/rswxykshh6zx1ih6v5cx3z3jdm7db4r8-gowrap-1.5.0 \
  /nix/store/3cs206bldj50dfxl6msg9sw8rjiw04wv-opencloud-8.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pawbv78kc53l1hrk620bdjkxw6grv554-opencloud-8.1.0 \
  /nix/store/lpam50p2y5igg6074s9j89dklghppxpv-opencloud-production-7.2.4 \
  /nix/store/24ah2rc83wjr07wb5qwfzvsbcdygrv1y-gowrap-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gowrap
- opencloud-production
- opencloud

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gowrap
- opencloud
- opencloud-production

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gowrap
- opencloud
- opencloud-production
