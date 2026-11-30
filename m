From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grandstream-home-api: 0.1.7 -> 0.1.8
Date: Mon, 30 Nov 2026 09:11:57 +0000
Message-ID: <595406.c7273872467@nixpkgs.nixlore.dev>
In-Reply-To: <595406@nixpkgs.nixlore.dev>
References: <595406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595406#issuecomment-7273872467
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595406`
Commit: [`aa2db47644c4c7b88aaa4cd0d5fb2e4271581c30`](https://github.com/NixOS/nixpkgs/commit/aa2db47644c4c7b88aaa4cd0d5fb2e4271581c30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa2db47644c4c7b88aaa4cd0d5fb2e4271581c30..pull/595406/head))
Merge: [`142297b0f69d4411b697af5892cae59c3391333a`](https://github.com/NixOS/nixpkgs/commit/142297b0f69d4411b697af5892cae59c3391333a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46386908066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dcnmbh78vqrksr4ifvx8xfa85plbvqpc-python3.13-grandstream-home-api-0.1.8 \
  /nix/store/jbrx9qpgm4l4mxp35zkjpncq39mrd8yg-python3.13-grandstream-home-api-0.1.8-dist \
  /nix/store/b5ldvkcnbzi9w0bqwd3js4jq4ihszhdx-python3.14-grandstream-home-api-0.1.8-dist \
  /nix/store/n4fqpmw7w15qic00ksn3ki5i0x4hsr0l-homeassistant-test-grandstream_home-2026.11.3 \
  /nix/store/c1b5xzrxskmr8s9pbr8qiq9pi7qb4bmh-python3.14-grandstream-home-api-0.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/siha3bw43n0jpz8h1z0brhv81nmi7ljd-python3.13-grandstream-home-api-0.1.8 \
  /nix/store/fgdhwxxrgra535vvqfymhxsh4zhg90zs-homeassistant-test-grandstream_home-2026.11.3 \
  /nix/store/rsclzcavj3bxwhwvqyvx6a7d4ir0hr3b-python3.14-grandstream-home-api-0.1.8-dist \
  /nix/store/virdzwgxkyqbfqdn6n2hr6hj2jrz5vpi-python3.13-grandstream-home-api-0.1.8-dist \
  /nix/store/q5n6vbfdyg4g5jbxi1xs9zp70d22f3gh-python3.14-grandstream-home-api-0.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqfr30pbf6q3d9gkrr5fpql10hsk3fys-python3.13-grandstream-home-api-0.1.8-dist \
  /nix/store/pbnzyjwakllmkmlm7cg6n5yiypxrs6g9-python3.13-grandstream-home-api-0.1.8 \
  /nix/store/nzc6va5hqqhw7mi4z1dbf2a8mgisydsc-python3.14-grandstream-home-api-0.1.8-dist \
  /nix/store/2ynyqdccj7p0iy8m1iawi9dcy9irj8bi-python3.14-grandstream-home-api-0.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.grandstream-home-api
- python314Packages.grandstream-home-api
- tests.home-assistant-components.grandstream_home

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.grandstream-home-api
- python314Packages.grandstream-home-api
- tests.home-assistant-components.grandstream_home

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.grandstream-home-api
- python314Packages.grandstream-home-api
