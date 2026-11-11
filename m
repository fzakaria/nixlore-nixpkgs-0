From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedds-cxx: 11.0.1 -> 11.1.0
Date: Wed, 11 Nov 2026 13:21:18 +0000
Message-ID: <585550.c6796950858@nixpkgs.nixlore.dev>
In-Reply-To: <585550@nixpkgs.nixlore.dev>
References: <585550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585550#issuecomment-6796950858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585550`
Commit: [`2badfb26289c9d7764d6d701d0a7780b1086a3fa`](https://github.com/NixOS/nixpkgs/commit/2badfb26289c9d7764d6d701d0a7780b1086a3fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2badfb26289c9d7764d6d701d0a7780b1086a3fa..pull/585550/head))
Merge: [`cbe0d48e77ec378fab07f66126426ea2f4ab567d`](https://github.com/NixOS/nixpkgs/commit/cbe0d48e77ec378fab07f66126426ea2f4ab567d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43026552282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/frqyvx3q9ran93hpxl1m001y0mlr82ca-cyclonedds-cxx-11.1.0-dev \
  /nix/store/6vg8gh6ly09ypcymwfg077m7im9p0cgk-cyclonedds-cxx-11.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfsbzk9dwyhnm5fp8ysyrr4pjdrr3knz-cyclonedds-cxx-11.1.0-dev \
  /nix/store/z8qsnfmzwzain6pv4nxxk55xd96ghvwj-cyclonedds-cxx-11.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsn651nnn619m5abs3mm6s6mbrj6q97a-cyclonedds-cxx-11.1.0 \
  /nix/store/kdz7vnqjnb8yl7y3s60bfg57dlzv2z81-cyclonedds-cxx-11.1.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cyclonedds-cxx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cyclonedds-cxx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cyclonedds-cxx
