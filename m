From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy-protobuf: 5.0.0 -> 5.1.0
Date: Sat, 31 Oct 2026 05:24:14 +0000
Message-ID: <520757.c6539529908@nixpkgs.nixlore.dev>
In-Reply-To: <520757@nixpkgs.nixlore.dev>
References: <520757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520757#issuecomment-6539529908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 520757 --eval local`
Commit: [`5a8b7c886d8be5a4d1ccdec0902b1d7943486b42`](https://github.com/NixOS/nixpkgs/commit/5a8b7c886d8be5a4d1ccdec0902b1d7943486b42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a8b7c886d8be5a4d1ccdec0902b1d7943486b42..pull/520757/head))
Merge: [`a1e28e64b249839d5adece8f62e78d35f42225ea`](https://github.com/NixOS/nixpkgs/commit/a1e28e64b249839d5adece8f62e78d35f42225ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41165862787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3awlpkivv5ql0fj3byw84hnlb3bmlmgp-python3.14-mypy-protobuf-5.1.0 \
  /nix/store/81iibhk29n3xfsp3rcwcrbqggw4v2ncc-python3.14-mypy-protobuf-5.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32xa835g6wn6shz1fd8lnnz8shzfag1s-python3.14-mypy-protobuf-5.1.0-dist \
  /nix/store/z14kc4gg4ds0kjkawj4f3q4lby4v1x9g-python3.14-mypy-protobuf-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7zza1p36x08dcm6zrvh1k61g4c2nbyh-python3.14-mypy-protobuf-5.1.0-dist \
  /nix/store/zp9qgssvmkf6pyq28i5sbpvgjc451mx5-python3.14-mypy-protobuf-5.1.0
```
---
### `x86_64-linux`

  :x: 62 packages failed to build:

- librelane
- anki
- mnemosyne
- openroad
- or-tools
- ki-ng
- modal
- python-matter-server
- python313Packages.amd-quark
- python313Packages.apache-beam
- python313Packages.dm-sonnet
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-wheels
- python313Packages.matter-python-client
- python313Packages.home-assistant-chip-core
- python313Packages.modal
- python313Packages.mypy-protobuf
- python313Packages.mlcroissant
- python313Packages.ortools
- python313Packages.slothy
- python313Packages.tensorflow-datasets
- python313Packages.clu
- python313Packages.python-matter-server
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.matter-python-client
- python314Packages.modal
- python314Packages.mypy-protobuf
- python314Packages.ortools
- python314Packages.apache-beam
- python314Packages.slothy
- slothy
- python314Packages.amd-quark
- python314Packages.python-matter-server
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cloud
- tests.home-assistant-components.august
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.cast
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.watts
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink
- tests.home-assistant-components.withings
- tests.home-assistant-components.toon

  :white_check_mark: 1 package built:

- mypy-protobuf

---
### `aarch64-linux`

  :x: 59 packages failed to build:

- anki
- mnemosyne
- modal
- ki-ng
- or-tools
- openroad
- librelane
- python-matter-server
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-wheels
- python313Packages.matter-python-client
- python313Packages.amd-quark
- python313Packages.modal
- python313Packages.mypy-protobuf
- python313Packages.ortools
- python313Packages.apache-beam
- python313Packages.slothy
- python313Packages.python-matter-server
- python314Packages.amd-quark
- python314Packages.apache-beam
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-wheels
- python314Packages.matter-python-client
- python314Packages.modal
- python314Packages.mypy-protobuf
- python314Packages.ortools
- python314Packages.home-assistant-chip-core
- python314Packages.slothy
- slothy
- python314Packages.python-matter-server
- python313Packages.mlcroissant
- tests.home-assistant-components.august
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.alexa
- tests.home-assistant-components.default_config
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.http
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.automation

  :white_check_mark: 1 package built:

- mypy-protobuf

---
### `aarch64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- anki
- ki-ng
- mnemosyne
- modal
- openroad
- or-tools
- python313Packages.amd-quark
- python313Packages.apache-beam
- python313Packages.mlcroissant
- python313Packages.modal
- python313Packages.mypy-protobuf
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.amd-quark
- python314Packages.apache-beam
- python314Packages.modal
- python314Packages.mypy-protobuf
- python314Packages.ortools
- python314Packages.slothy
- slothy

  :white_check_mark: 1 package built:

- mypy-protobuf
