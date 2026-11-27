From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airos: 0.6.14 -> 0.6.16
Date: Fri, 27 Nov 2026 22:51:37 +0000
Message-ID: <594264.c7229676235@nixpkgs.nixlore.dev>
In-Reply-To: <594264@nixpkgs.nixlore.dev>
References: <594264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594264#issuecomment-7229676235
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594264`
Commit: [`9364ddec8b5280879112e3b51eec6cfe8c76f17d`](https://github.com/NixOS/nixpkgs/commit/9364ddec8b5280879112e3b51eec6cfe8c76f17d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9364ddec8b5280879112e3b51eec6cfe8c76f17d..pull/594264/head))
Merge: [`9cd8b51665378d2f1bba77cc66b8b3133c861421`](https://github.com/NixOS/nixpkgs/commit/9cd8b51665378d2f1bba77cc66b8b3133c861421)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46077662160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n90i0l8hp1dkh9n3623mdc90aix0d209-python3.14-airos-0.6.16-dist \
  /nix/store/fq1w3y9xc5w8l33bfwjkv783iv1qmmv9-python3.14-airos-0.6.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0jdcgrwkg773kg8y9gd95502qim1c2x-python3.14-airos-0.6.16-dist \
  /nix/store/5j2i64bb6xxaxckjcdniqks52yjq3zkw-python3.14-airos-0.6.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j658pcp885drkc1sy4x9plnvdyzkggb4-python3.14-airos-0.6.16 \
  /nix/store/9ff66wh2074c2lp4gp4dfxnwpb2js2fr-python3.14-airos-0.6.16-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.airos
- tests.home-assistant-components.airos

  :white_check_mark: 1 package built:

- python314Packages.airos

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.airos
- tests.home-assistant-components.airos

  :white_check_mark: 1 package built:

- python314Packages.airos

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.airos

  :white_check_mark: 1 package built:

- python314Packages.airos
