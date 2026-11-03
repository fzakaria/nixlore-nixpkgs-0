From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smoked-salmon: 0.20.0 -> 0.22.0
Date: Tue, 03 Nov 2026 05:04:05 +0000
Message-ID: <582420.c6595910264@nixpkgs.nixlore.dev>
In-Reply-To: <582420@nixpkgs.nixlore.dev>
References: <582420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582420#issuecomment-6595910264
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582420`
Commit: [`a70013f8e22ae01239def6267843fbb908dd98de`](https://github.com/NixOS/nixpkgs/commit/a70013f8e22ae01239def6267843fbb908dd98de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a70013f8e22ae01239def6267843fbb908dd98de..pull/582420/head))
Merge: [`e84d6c3977ab985715cbd9ec4a37935258cfc9b3`](https://github.com/NixOS/nixpkgs/commit/e84d6c3977ab985715cbd9ec4a37935258cfc9b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41578449720/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85blal1rmflmyi8dnjyzcmpd7xa08ynp-smoked-salmon-0.22.0 \
  /nix/store/7zsbz3hnqsf787lly482r66sic0rv3r3-smoked-salmon-0.22.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gv9dzdd3cp61mycq08s84gdwh4bcgic-smoked-salmon-0.22.0 \
  /nix/store/4mc7qh1jaxlpgfnv376v58z3335lbfqx-smoked-salmon-0.22.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v754bizs80hmrd2aaccl6xhq2cq1q4a9-smoked-salmon-0.22.0 \
  /nix/store/qbb08z0j3ljn0r2nn0w40kiwgq4lvk6r-smoked-salmon-0.22.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smoked-salmon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smoked-salmon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- smoked-salmon
