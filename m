From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-client: drop
Date: Tue, 18 Nov 2025 10:13:14 +0000
Message-ID: <462851.c3546672955@nixpkgs.nixlore.dev>
In-Reply-To: <462851@nixpkgs.nixlore.dev>
References: <462851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462851#issuecomment-3546672955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462851`
Commit: [`d83794077302d1a48871537c5eb556f3212d6d88`](https://github.com/NixOS/nixpkgs/commit/d83794077302d1a48871537c5eb556f3212d6d88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d83794077302d1a48871537c5eb556f3212d6d88..pull/462851/head))
Merge: [`dbdcf4ee572d318ae678d40e91063fa346f4d2c5`](https://github.com/NixOS/nixpkgs/commit/dbdcf4ee572d318ae678d40e91063fa346f4d2c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19462076016

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462851-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g2rzj8cdwhl4ynipwf3yv7b7a68gnr7z-python3.12-proton-client-0.7.1-unstable-2023-04-13 \
  /nix/store/chyqpdqvvhh3zm6i9v8irsmv7ym9l0qz-python3.12-proton-client-0.7.1-unstable-2023-04-13-dist \
  /nix/store/hkw6k8iypf0b2hv2rl2ww57mmb7c2394-python3.13-proton-client-0.7.1-unstable-2023-04-13 \
  /nix/store/0i5917gf8kszcqrbfrdfm38phjlcpsba-python3.13-proton-client-0.7.1-unstable-2023-04-13-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462851-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qcpxqspp74jyavf866b5fx9kq3l23x9-python3.12-proton-client-0.7.1-unstable-2023-04-13 \
  /nix/store/7mi0chfz6kz4cxjr9hih29xkhygjv7s9-python3.12-proton-client-0.7.1-unstable-2023-04-13-dist \
  /nix/store/dls7sr3m91ghlg0dm275nnjfmq8id7nz-python3.13-proton-client-0.7.1-unstable-2023-04-13 \
  /nix/store/c427bpaydj6wd8cwn34i67maxp8606v0-python3.13-proton-client-0.7.1-unstable-2023-04-13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.proton-client
- python312Packages.proton-client.dist
- python313Packages.proton-client
- python313Packages.proton-client.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.proton-client
- python312Packages.proton-client.dist
- python313Packages.proton-client
- python313Packages.proton-client.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
