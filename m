From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minify: 2.24.25 -> 2.25.0
Date: Wed, 18 Nov 2026 18:17:52 +0000
Message-ID: <589987.c6987475786@nixpkgs.nixlore.dev>
In-Reply-To: <589987@nixpkgs.nixlore.dev>
References: <589987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589987#issuecomment-6987475786
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589987`
Commit: [`49cfad92f33d151d92cad2098999628f069eb7a3`](https://github.com/NixOS/nixpkgs/commit/49cfad92f33d151d92cad2098999628f069eb7a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49cfad92f33d151d92cad2098999628f069eb7a3..pull/589987/head))
Merge: [`fe45b384ab510daba84aada0bcc715017757a9c4`](https://github.com/NixOS/nixpkgs/commit/fe45b384ab510daba84aada0bcc715017757a9c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44367052332/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/imw6nrgc6d65xsxcg6fvgds4101w3i81-minify-2.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fa5rn3iil0w0b1rwfmj9a64bj6rcg3vc-minify-2.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64laj8kmmxxmfswjb0razgjszy94x7b8-minify-2.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- minify

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- minify
