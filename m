From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: 1.54.0 -> 1.54.1
Date: Tue, 20 Oct 2026 12:27:59 +0000
Message-ID: <573551.c6290832929@nixpkgs.nixlore.dev>
In-Reply-To: <573551@nixpkgs.nixlore.dev>
References: <573551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573551#issuecomment-6290832929
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573551`
Commit: [`beddf4b8b3073d97c844bd854473e682b21ceca6`](https://github.com/NixOS/nixpkgs/commit/beddf4b8b3073d97c844bd854473e682b21ceca6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/beddf4b8b3073d97c844bd854473e682b21ceca6..pull/573551/head))
Merge: [`863b92aa43e5303a21853a7c8310655b2a7c00dc`](https://github.com/NixOS/nixpkgs/commit/863b92aa43e5303a21853a7c8310655b2a7c00dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39420657350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mln6clf670xkf3rcdl67cfiinjg08qzf-syft-1.54.1 \
  /nix/store/5i00h98gis7nwfww52g8i62vqfqf21kq-bomly-0.24.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm4qshvj3vba9q4pi87lfxw6j9s32043-bomly-0.24.2 \
  /nix/store/0sjrsr4hlf02nwn59ycnnbdv5z28yhbj-syft-1.54.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gs7nbhn69f5bzs6831g55ly6770216ix-syft-1.54.1 \
  /nix/store/6jiahyj32iaw6883jxb00zk0cbk8izkb-bomly-0.24.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- syft
- bomly

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- syft
- bomly

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bomly
- syft
