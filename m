From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.subarulink: 0.7.19 -> 0.7.21
Date: Fri, 23 Oct 2026 14:10:55 +0000
Message-ID: <549430.c6366872557@nixpkgs.nixlore.dev>
In-Reply-To: <549430@nixpkgs.nixlore.dev>
References: <549430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549430#issuecomment-6366872557
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 549430`
Commit: [`8771dbc7504d1d6c7db7c7b7af6c55bd5de500ef`](https://github.com/NixOS/nixpkgs/commit/8771dbc7504d1d6c7db7c7b7af6c55bd5de500ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8771dbc7504d1d6c7db7c7b7af6c55bd5de500ef..pull/549430/head))
Merge: [`2eb994c2da48f1d0bfca7a68fb885adc1c9bee1f`](https://github.com/NixOS/nixpkgs/commit/2eb994c2da48f1d0bfca7a68fb885adc1c9bee1f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39966734396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbhy8k2blymbnnf8k4cbf95n7wb9yfnh-python3.14-subarulink-0.7.21 \
  /nix/store/p4j9lfbv0k1i7ady2cd8rnbx5azwnbv7-homeassistant-test-subaru-2026.10.2 \
  /nix/store/bsjy5cndywjq0zhrzgdsbl9kpai0bnp0-python3.14-subarulink-0.7.21-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnkqd1fqxsy3h0hpsm5fa3b0lbn8aai0-python3.14-subarulink-0.7.21 \
  /nix/store/gaif7sdirr6n8irljshyz3vfpryf3gl1-python3.14-subarulink-0.7.21-dist \
  /nix/store/7989kb1nwrr1zqwxm9cwy1ny47vxxs5m-homeassistant-test-subaru-2026.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5jhfilmmn4iwbf6lyslxg6884lb0jss-python3.14-subarulink-0.7.21 \
  /nix/store/7h7czmza8viipbdnipaj24y5s9rf278p-python3.14-subarulink-0.7.21-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.subarulink

  :white_check_mark: 2 packages built:

- python314Packages.subarulink
- tests.home-assistant-components.subaru

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.subarulink

  :white_check_mark: 2 packages built:

- python314Packages.subarulink
- tests.home-assistant-components.subaru

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.subarulink

  :white_check_mark: 1 package built:

- python314Packages.subarulink
