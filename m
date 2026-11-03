From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FinanceQuote: 1.71 -> 1.72
Date: Tue, 03 Nov 2026 08:31:28 +0000
Message-ID: <581774.c6598967422@nixpkgs.nixlore.dev>
In-Reply-To: <581774@nixpkgs.nixlore.dev>
References: <581774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581774#issuecomment-6598967422
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581774`
Commit: [`35345853a544882e04944a96d2aec2912d28d0ef`](https://github.com/NixOS/nixpkgs/commit/35345853a544882e04944a96d2aec2912d28d0ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35345853a544882e04944a96d2aec2912d28d0ef..pull/581774/head))
Merge: [`9e17306e845c03d49101f91d0764f5135029595d`](https://github.com/NixOS/nixpkgs/commit/9e17306e845c03d49101f91d0764f5135029595d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41601063093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6alra8g66ddik6jc3pqwwy7bbl791dkd-perl5.42.3-Finance-Quote-1.72-devdoc \
  /nix/store/dczqm0g0c8jvv1l6sb80m1sgn5sm111v-gnucash-5.17 \
  /nix/store/b8l0ni77m9q8np378lb5r9wa03czff5b-gnucash-5.17 \
  /nix/store/gqgz6dwzh2bh6w7w5r2a970zdjp7f8yz-perl5.42.3-Finance-Quote-1.72
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yr8sg9v12h3y00imaw4dvpjawnscklsa-perl5.42.3-Finance-Quote-1.72-devdoc \
  /nix/store/x47zc3n7jlw78g1bql3sadzlhml3plr5-perl5.42.3-Finance-Quote-1.72 \
  /nix/store/l2lw1zh287s96zkjz4dxd97fsmqa8spm-gnucash-5.17 \
  /nix/store/q9l8nyahvw3snj50wdr6qjmwbnal7kx1-gnucash-5.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kdyp61yzc857lpj6ba8j585fd4av8xcv-perl5.42.3-Finance-Quote-1.72 \
  /nix/store/qkz0yvildrsg9prxb9yg08j3x258cm9l-perl5.42.3-Finance-Quote-1.72-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- perlPackages.FinanceQuote (perl5Packages.FinanceQuote)
- gnucash (python314Packages.gnucash)
- python313Packages.gnucash

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- perlPackages.FinanceQuote (perl5Packages.FinanceQuote)
- gnucash (python314Packages.gnucash)
- python313Packages.gnucash

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- perlPackages.FinanceQuote (perl5Packages.FinanceQuote)
