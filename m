From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic_1: 1.10.24 -> 1.10.26
Date: Sat, 31 Oct 2026 14:19:15 +0000
Message-ID: <473160.c6544586322@nixpkgs.nixlore.dev>
In-Reply-To: <473160@nixpkgs.nixlore.dev>
References: <473160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473160#issuecomment-6544586322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 473160 --eval local`
Commit: [`296a0ca60a0eaf055dfc54435d145e7a379e8a38`](https://github.com/NixOS/nixpkgs/commit/296a0ca60a0eaf055dfc54435d145e7a379e8a38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/296a0ca60a0eaf055dfc54435d145e7a379e8a38..pull/473160/head))
Merge: [`581f9e1f1d3a24db56effe57eefbb4f489d6c1a5`](https://github.com/NixOS/nixpkgs/commit/581f9e1f1d3a24db56effe57eefbb4f489d6c1a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41207314471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akk0yblpxxv318lnbzfky3923rnqf295-krr-1.28.0-dist \
  /nix/store/rvfp00ppicai8sa5if9c87xr2vr8zmg5-python3.13-pydantic-1.10.26-dist \
  /nix/store/9qsrd075mcsncsw1jlxq8g749w2bb03s-krr-1.28.0 \
  /nix/store/marxnxbmjnvgz2842mrlgcghhdb9xshl-python3.13-pydantic-1.10.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybxz92qzrvq349safws0gj56pzx5ivv4-python3.13-pydantic-1.10.26 \
  /nix/store/ymkacwfb4n94zr3acd2y01qqqwh7fyvz-python3.13-pydantic-1.10.26-dist \
  /nix/store/j39fbz8x7iz9gcgcb46lfaml0yvn8gmp-krr-1.28.0-dist \
  /nix/store/2i4g87m206nm9b66c6mwhhg24n5hx02n-krr-1.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pydantic_1
- krr

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pydantic_1
- krr

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- krr
- python313Packages.pydantic_1
