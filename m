From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: 5.1.2 -> 5.1.3
Date: Fri, 06 Nov 2026 01:32:11 +0000
Message-ID: <583762.c6674309613@nixpkgs.nixlore.dev>
In-Reply-To: <583762@nixpkgs.nixlore.dev>
References: <583762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583762#issuecomment-6674309613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583762`
Commit: [`3ccef178adbd9dcf50ca578eeb77e03b704f7b48`](https://github.com/NixOS/nixpkgs/commit/3ccef178adbd9dcf50ca578eeb77e03b704f7b48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ccef178adbd9dcf50ca578eeb77e03b704f7b48..pull/583762/head))
Merge: [`25f079d1b1636acbf5e9e5ad22a4f7559402ea72`](https://github.com/NixOS/nixpkgs/commit/25f079d1b1636acbf5e9e5ad22a4f7559402ea72)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142314523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1g5jgc01dxcg69zb1nsscj29hp1gldhn-easyeasm-1.0.6 \
  /nix/store/hyvh3jl94achwlipmzf1jq8mcwq5bw1s-amass-5.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m68x1z428z7b3hbwdlspdspc5m31qdwp-amass-5.1.3 \
  /nix/store/73sdyh0vw4yfggb62v39p8msip85xdsg-easyeasm-1.0.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hgpj3hhhc2cbpq7dnj3ifqwpqnw8m0as-easyeasm-1.0.6 \
  /nix/store/vhl0chqxsp8sghfjdsnv605han9hadsq-amass-5.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- amass
- easyeasm

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- amass
- easyeasm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- amass
- easyeasm
