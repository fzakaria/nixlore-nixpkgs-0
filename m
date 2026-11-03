From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenshot-audio: 1.0.1 -> 1.0.2
Date: Tue, 03 Nov 2026 08:56:01 +0000
Message-ID: <581616.c6599399556@nixpkgs.nixlore.dev>
In-Reply-To: <581616@nixpkgs.nixlore.dev>
References: <581616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581616#issuecomment-6599399556
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581616`
Commit: [`85e4ccdb06f45876fee2fc1c620286c4982cc746`](https://github.com/NixOS/nixpkgs/commit/85e4ccdb06f45876fee2fc1c620286c4982cc746) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85e4ccdb06f45876fee2fc1c620286c4982cc746..pull/581616/head))
Merge: [`013e6175c379e4db5f857837da731ff7b6c1a95e`](https://github.com/NixOS/nixpkgs/commit/013e6175c379e4db5f857837da731ff7b6c1a95e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41605273713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0sxvrab653g4pwgkpz7dzhp5rjnbng34-libopenshot-audio-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1m27ylab3a6dyp9immbxc9xwwqbr8x2-libopenshot-audio-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1gkhzhh0ph6hb6aq8qxmp11xjdj5d04-libopenshot-audio-1.0.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- libopenshot
- openshot-qt

  :white_check_mark: 1 package built:

- libopenshot-audio

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- libopenshot
- openshot-qt

  :white_check_mark: 1 package built:

- libopenshot-audio

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- libopenshot
- openshot-qt

  :white_check_mark: 1 package built:

- libopenshot-audio
