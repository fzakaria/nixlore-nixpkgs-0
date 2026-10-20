From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-cli: 4.78.0 -> 4.79.0
Date: Tue, 20 Oct 2026 11:37:24 +0000
Message-ID: <573709.c6289970788@nixpkgs.nixlore.dev>
In-Reply-To: <573709@nixpkgs.nixlore.dev>
References: <573709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573709#issuecomment-6289970788
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573709`
Commit: [`9598bfa67fe1c3e5f00f9760bffd8b288d221cf9`](https://github.com/NixOS/nixpkgs/commit/9598bfa67fe1c3e5f00f9760bffd8b288d221cf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9598bfa67fe1c3e5f00f9760bffd8b288d221cf9..pull/573709/head))
Merge: [`9e4c6914e2c7efc3dfcc4032f3e28c05b9a98c0f`](https://github.com/NixOS/nixpkgs/commit/9e4c6914e2c7efc3dfcc4032f3e28c05b9a98c0f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39415728614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdv6l7wmk5p74wixvvfs2nwsgyphzzbd-confluent-cli-4.79.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ds8cd5a6h9yd7wmin0nmgga96nmnsqw7-confluent-cli-4.79.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmca6056f40zfbrxyg0jdca3hlk01604-confluent-cli-4.79.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confluent-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- confluent-cli
