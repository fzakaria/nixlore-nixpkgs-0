From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsh: 1.7.0 -> 1.10.1
Date: Sun, 22 Nov 2026 08:43:45 +0000
Message-ID: <591601.c7076699107@nixpkgs.nixlore.dev>
In-Reply-To: <591601@nixpkgs.nixlore.dev>
References: <591601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591601#issuecomment-7076699107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591601`
Commit: [`c5d7249fd93b85914c535c586389cb9c4f387e4e`](https://github.com/NixOS/nixpkgs/commit/c5d7249fd93b85914c535c586389cb9c4f387e4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5d7249fd93b85914c535c586389cb9c4f387e4e..pull/591601/head))
Merge: [`7b45caa70be47aab6417b45d462110f7aa20a71e`](https://github.com/NixOS/nixpkgs/commit/7b45caa70be47aab6417b45d462110f7aa20a71e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000539948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z03bkmc3slar88zx0r4r8p4q6awlhr6z-lsh-1.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxl5zvangn8x4zrdsckp13w0i0hh6x12-lsh-1.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2xycv519l52h7n7zdg13sgmi4bi601x-lsh-1.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lsh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lsh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lsh
