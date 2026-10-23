From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-lists: 1.5.4 -> 1.5.9
Date: Fri, 23 Oct 2026 07:36:47 +0000
Message-ID: <555272.c6359948021@nixpkgs.nixlore.dev>
In-Reply-To: <555272@nixpkgs.nixlore.dev>
References: <555272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555272#issuecomment-6359948021
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555272`
Commit: [`d25c65ac1f6d9a6261b712a744b7fe7546c2fba5`](https://github.com/NixOS/nixpkgs/commit/d25c65ac1f6d9a6261b712a744b7fe7546c2fba5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d25c65ac1f6d9a6261b712a744b7fe7546c2fba5..pull/555272/head))
Merge: [`d8c100686a083d7477455b85efd3cef11e5152ae`](https://github.com/NixOS/nixpkgs/commit/d8c100686a083d7477455b85efd3cef11e5152ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39918432921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snjas0cqc2fgyfxrp8462292iy6iblw3-vimplugin-coc-lists-1.5.9 \
  /nix/store/kv98ygv17lc0gc3ycsj42v0wp3f3s9fm-coc-lists-1.5.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sa1h8kfjpfwy3852fk33kddgakfy9nad-coc-lists-1.5.9 \
  /nix/store/lyfgn293ii68j73m4cklvmiq6chqmb3w-vimplugin-coc-lists-1.5.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6gs2q1xyds3yj74cznn74h5d19c5vwhv-vimplugin-coc-lists-1.5.9 \
  /nix/store/bkpbrz657rk2gg3nv87mzq6kmzhmynqv-coc-lists-1.5.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-lists
- vimPlugins.coc-lists

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-lists
- vimPlugins.coc-lists

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-lists
- vimPlugins.coc-lists
