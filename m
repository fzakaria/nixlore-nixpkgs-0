From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plantuml-markdown: 3.11.2 -> 3.11.6
Date: Wed, 04 Nov 2026 08:18:54 +0000
Message-ID: <568320.c6626095543@nixpkgs.nixlore.dev>
In-Reply-To: <568320@nixpkgs.nixlore.dev>
References: <568320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568320#issuecomment-6626095543
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568320`
Commit: [`a02c281c37861f4cd66738053e51a16b5cf461e3`](https://github.com/NixOS/nixpkgs/commit/a02c281c37861f4cd66738053e51a16b5cf461e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a02c281c37861f4cd66738053e51a16b5cf461e3..pull/568320/head))
Merge: [`6b635bf91bd04045d8eb8a6527e485da2c67138c`](https://github.com/NixOS/nixpkgs/commit/6b635bf91bd04045d8eb8a6527e485da2c67138c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797676378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjs65jqvdibhjfmaygajxrgv2g5xhzfj-python3.13-plantuml-markdown-3.11.5-dist \
  /nix/store/frrkcy0f3w18wdrcwx5z5yxvxhh9m57w-python3.14-plantuml-markdown-3.11.5-dist \
  /nix/store/dy5d2ar2n7x610cawwvzbd4ny8qw7mcx-python3.14-plantuml-markdown-3.11.5 \
  /nix/store/12igzy6apv752vqrw3z9r7h0ixfplhsk-python3.13-plantuml-markdown-3.11.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/piz5im160zxmwk82f8msdyjflcbiyrah-python3.14-plantuml-markdown-3.11.5-dist \
  /nix/store/7n64yykw4z32350s7mhm33wa7nx2dx0q-python3.13-plantuml-markdown-3.11.5 \
  /nix/store/ypivm3k67cgkx8dsgis2r4s5jspfvd3x-python3.13-plantuml-markdown-3.11.5-dist \
  /nix/store/h8nl4r0jryr7jqykgd3a1k4ysj5yd73w-python3.14-plantuml-markdown-3.11.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rww4129i4qk3f38xs62ry5q3fl9xmra-python3.14-plantuml-markdown-3.11.5 \
  /nix/store/2af7qypc9y6sv979flk6g75386y8kfv1-python3.13-plantuml-markdown-3.11.5 \
  /nix/store/4hxg21j9qip8gh1p1jxfb1q2419s3cmm-python3.14-plantuml-markdown-3.11.5-dist \
  /nix/store/syxq4ncjqqb9flrwwbmwhqsmkjra7x3r-python3.13-plantuml-markdown-3.11.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.plantuml-markdown
- python314Packages.plantuml-markdown

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.plantuml-markdown
- python313Packages.plantuml-markdown

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.plantuml-markdown
- python314Packages.plantuml-markdown
