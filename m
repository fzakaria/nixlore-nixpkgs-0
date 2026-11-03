From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: 3.0.5 -> 3.2.0
Date: Tue, 03 Nov 2026 05:58:47 +0000
Message-ID: <582351.c6596619591@nixpkgs.nixlore.dev>
In-Reply-To: <582351@nixpkgs.nixlore.dev>
References: <582351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582351#issuecomment-6596619591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582351`
Commit: [`4f2175e961dcf928a57f9f203958f9bea0f46b09`](https://github.com/NixOS/nixpkgs/commit/4f2175e961dcf928a57f9f203958f9bea0f46b09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f2175e961dcf928a57f9f203958f9bea0f46b09..pull/582351/head))
Merge: [`f21d399677190f373efb846b0407184d3562692d`](https://github.com/NixOS/nixpkgs/commit/f21d399677190f373efb846b0407184d3562692d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41584875635/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/df9cpf5aczwyv6rg62xi5zd9jmqy60vg-gpauth-3.2.0 \
  /nix/store/28fkydwc7z485n1fqs61d1wjqv17rwr8-gpclient-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z1ydzz7c5v6q5ivsyqhzy4j25f8qfl0g-gpauth-3.2.0 \
  /nix/store/sdrw8l0cyhydmll3z9zbpj8216isx0ra-gpclient-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hac3xj4lj2lzr41zdc93p351b3mxjhr2-gpauth-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 package built:

- gpauth
