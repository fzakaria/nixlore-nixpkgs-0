From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.curl: 0.10.0 -> 0.10.1
Date: Fri, 30 Oct 2026 12:16:11 +0000
Message-ID: <578805.c6522614925@nixpkgs.nixlore.dev>
In-Reply-To: <578805@nixpkgs.nixlore.dev>
References: <578805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578805#issuecomment-6522614925
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578805`
Commit: [`24a623797bb263b405b973d1d5e2a7070c9b8da2`](https://github.com/NixOS/nixpkgs/commit/24a623797bb263b405b973d1d5e2a7070c9b8da2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24a623797bb263b405b973d1d5e2a7070c9b8da2..pull/578805/head))
Merge: [`006f91751f401d7d9084f15e1543716232dd21a3`](https://github.com/NixOS/nixpkgs/commit/006f91751f401d7d9084f15e1543716232dd21a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41052393903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnx504gp8z9s6kz4wlw2624mv11ci60i-ocaml5.5.1-curl_lwt-0.10.1 \
  /nix/store/fpglklbvaamw2jpjbs7gi17khsk7rp93-ocaml5.5.1-curl-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6c6i94zs0cdvgs42k9hfnv8a6yyqi68x-ocaml5.5.1-curl-0.10.1 \
  /nix/store/ran239crm12ajp4ac0w71z86ssziin16-ocaml5.5.1-curl_lwt-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zs8az0z2ysq5avnbmcqh6mvkzxrly2l-ocaml5.5.1-curl-0.10.1 \
  /nix/store/qgcb4vqn584h78s3xq95c6pi783bnd9z-ocaml5.5.1-curl_lwt-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.curl (ocamlPackages_latest.curl)
- ocamlPackages.curl_lwt (ocamlPackages_latest.curl_lwt)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.curl (ocamlPackages_latest.curl)
- ocamlPackages.curl_lwt (ocamlPackages_latest.curl_lwt)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.curl (ocamlPackages_latest.curl)
- ocamlPackages.curl_lwt (ocamlPackages_latest.curl_lwt)
