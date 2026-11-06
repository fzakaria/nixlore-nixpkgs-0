From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-rust-analyzer: 0-unstable-2026-10-01 -> 0-unstable-2026-11-05
Date: Fri, 06 Nov 2026 01:00:48 +0000
Message-ID: <583801.c6673759733@nixpkgs.nixlore.dev>
In-Reply-To: <583801@nixpkgs.nixlore.dev>
References: <583801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583801#issuecomment-6673759733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583801`
Commit: [`a0996710be639f214f3fa012d978974217655fb8`](https://github.com/NixOS/nixpkgs/commit/a0996710be639f214f3fa012d978974217655fb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0996710be639f214f3fa012d978974217655fb8..pull/583801/head))
Merge: [`c6e259ac8e0f644e749e48a8e1265abf90dc23aa`](https://github.com/NixOS/nixpkgs/commit/c6e259ac8e0f644e749e48a8e1265abf90dc23aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140210297/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrrshzhbayaaz6mbk4ikgg0bl00z3mvz-vimplugin-coc-rust-analyzer-0-unstable-2026-11-05 \
  /nix/store/zhvw4slfyhv8yxsvsfzbl5ggc2az38kw-coc-rust-analyzer-0-unstable-2026-11-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvdp47lc5860110c6bj5sngzzni12m5n-vimplugin-coc-rust-analyzer-0-unstable-2026-11-05 \
  /nix/store/3hajl0pmwd7glh7lqz986bdvzhnc7ygy-coc-rust-analyzer-0-unstable-2026-11-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15hnmsasa2jj4f1w8bl51vkvhy5dxd4d-vimplugin-coc-rust-analyzer-0-unstable-2026-11-05 \
  /nix/store/d66mfq1mmr3s98w4ybyh0bpkgxyz25vr-coc-rust-analyzer-0-unstable-2026-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-rust-analyzer
- vimPlugins.coc-rust-analyzer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vimPlugins.coc-rust-analyzer
- coc-rust-analyzer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-rust-analyzer
- vimPlugins.coc-rust-analyzer
