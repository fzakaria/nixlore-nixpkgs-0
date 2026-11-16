From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 12.6.1 -> 12.7.0
Date: Mon, 16 Nov 2026 23:37:46 +0000
Message-ID: <588764.c6932723304@nixpkgs.nixlore.dev>
In-Reply-To: <588764@nixpkgs.nixlore.dev>
References: <588764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588764#issuecomment-6932723304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588764`
Commit: [`0c5f8ec3dd8f97461722727803fdf77a5641c66a`](https://github.com/NixOS/nixpkgs/commit/0c5f8ec3dd8f97461722727803fdf77a5641c66a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c5f8ec3dd8f97461722727803fdf77a5641c66a..pull/588764/head))
Merge: [`52ea0963d9a5edfd24d59dc2dac0a048207e47c6`](https://github.com/NixOS/nixpkgs/commit/52ea0963d9a5edfd24d59dc2dac0a048207e47c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43979442760/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0vkvgcmf9hms01frf9z69h9d1pykdis-gitkraken-12.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzxpv7zd8jj0fihf5wf1xf4jifvbhx9r-gitkraken-12.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitkraken

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitkraken
