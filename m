From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pure-html: 3.11.2 -> 4.0.0
Date: Wed, 21 Oct 2026 22:51:07 +0000
Message-ID: <567606.c6328306650@nixpkgs.nixlore.dev>
In-Reply-To: <567606@nixpkgs.nixlore.dev>
References: <567606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567606#issuecomment-6328306650
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567606`
Commit: [`0685c3435cfca94457a0bfc900647598b3f87487`](https://github.com/NixOS/nixpkgs/commit/0685c3435cfca94457a0bfc900647598b3f87487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0685c3435cfca94457a0bfc900647598b3f87487..pull/567606/head))
Merge: [`441c5c419dba6a8cc6214939722759648dbd3961`](https://github.com/NixOS/nixpkgs/commit/441c5c419dba6a8cc6214939722759648dbd3961)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39688932805/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qq2df2zmcgsmwmib5l5gnc0zr5nvhwk-ocaml5.5.1-pure-html-4.0.0 \
  /nix/store/fbjz7q7fqnfsnv61y2rwn9myqhyj42mi-ocaml5.5.1-dream-html-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z674z04d324fp26br68rhqlrcxbkrj2r-ocaml5.5.1-dream-html-4.0.0 \
  /nix/store/fq1n2jl46d64d82z712q97vwb9mc6h9x-ocaml5.5.1-pure-html-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xv71qanmgag8riz13r70kmcyvrbyajwx-ocaml5.5.1-dream-html-4.0.0 \
  /nix/store/a1438ndl0k14h8cyxxgsk7sdvdn8kadc-ocaml5.5.1-pure-html-4.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.pure-html (ocamlPackages_latest.pure-html)
- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.pure-html (ocamlPackages_latest.pure-html)
- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.dream-html (ocamlPackages_latest.dream-html)
- ocamlPackages.pure-html (ocamlPackages_latest.pure-html)
