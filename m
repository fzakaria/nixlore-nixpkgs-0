From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sauce-connect: 5.5.3 -> 5.5.7 - #585215
Date: Tue, 01 Dec 2026 16:34:42 +0000
Message-ID: <596170.c7317837434@nixpkgs.nixlore.dev>
In-Reply-To: <596170@nixpkgs.nixlore.dev>
References: <596170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596170#issuecomment-7317837434
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older run of `nixpkgs-review` from original update PR.

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585215`
Commit: [`fb5135608577ab920cf03c43b62d62499beb56df`](https://github.com/NixOS/nixpkgs/commit/fb5135608577ab920cf03c43b62d62499beb56df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb5135608577ab920cf03c43b62d62499beb56df..pull/585215/head))
Merge: [`62aeab8c68bfc715494a8c8e3857224662b3f7f2`](https://github.com/NixOS/nixpkgs/commit/62aeab8c68bfc715494a8c8e3857224662b3f7f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43029256841/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42klkckc4laj379k5ypld2wsl9rlg3kh-sauce-connect-5.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14gyi57jxh0v3bjlxq1iby6zi0rhd2ws-sauce-connect-5.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s923hy4k8nffxgfz6w23i8gh8f74k7m7-sauce-connect-5.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sauce-connect

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sauce-connect

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sauce-connect

_Originally posted by @yzhou216 in https://github.com/NixOS/nixpkgs/issues/585215#issuecomment-6797270469_
