From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-cli: 2.18.8 -> 2.19.2
Date: Tue, 20 Oct 2026 04:16:13 +0000
Message-ID: <574982.c6283249117@nixpkgs.nixlore.dev>
In-Reply-To: <574982@nixpkgs.nixlore.dev>
References: <574982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574982#issuecomment-6283249117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574982`
Commit: [`2e3441e6e396b1c3dbd1cdddc7364ae7eda39098`](https://github.com/NixOS/nixpkgs/commit/2e3441e6e396b1c3dbd1cdddc7364ae7eda39098) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e3441e6e396b1c3dbd1cdddc7364ae7eda39098..pull/574982/head))
Merge: [`b6f35f595e7e96db4c854e6c4075842210869897`](https://github.com/NixOS/nixpkgs/commit/b6f35f595e7e96db4c854e6c4075842210869897)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366155602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1isnbbmrhvvawish6ddsiqwn7nx826p-livekit-cli-2.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c172a65875g16qs27d7gkqxas0nx6xf8-livekit-cli-2.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2k26s56ygh93kzfvp6dgkh954d308ky1-livekit-cli-2.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livekit-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- livekit-cli
