From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c: 1.12.1 -> 1.12.2
Date: Fri, 23 Oct 2026 08:47:21 +0000
Message-ID: <554544.c6361106524@nixpkgs.nixlore.dev>
In-Reply-To: <554544@nixpkgs.nixlore.dev>
References: <554544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554544#issuecomment-6361106524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554544`
Commit: [`16f696402f2308aa8805d99ff5765e581ada7700`](https://github.com/NixOS/nixpkgs/commit/16f696402f2308aa8805d99ff5765e581ada7700) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16f696402f2308aa8805d99ff5765e581ada7700..pull/554544/head))
Merge: [`9a195df072c3d53ea69dd6389219d6deb41eeade`](https://github.com/NixOS/nixpkgs/commit/9a195df072c3d53ea69dd6389219d6deb41eeade)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39925478422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9zzfpbsp2b1xkqab0cwgqw2jfxxjazkn-avro-c-1.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h5fb8fgdzsrqzgph3grd3l51kqhpb91-avro-c-1.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhs7cv4ilkikng1rir3xjmqr29v4im2x-avro-c-1.12.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- libserdes
- kcat

  :white_check_mark: 1 package built:

- avro-c

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- libserdes
- kcat

  :white_check_mark: 1 package built:

- avro-c

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- kcat
- libserdes

  :white_check_mark: 1 package built:

- avro-c
