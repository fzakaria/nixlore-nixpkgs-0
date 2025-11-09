From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: init at 0.1.2
Date: Sun, 09 Nov 2025 03:33:36 +0000
Message-ID: <459949.c3507483236@nixpkgs.nixlore.dev>
In-Reply-To: <459949@nixpkgs.nixlore.dev>
References: <459949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459949#issuecomment-3507483236
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459949`
Commit: [`29121bd2f0a0fa528c0116c2f9a74df9aa9966a0`](https://github.com/NixOS/nixpkgs/commit/29121bd2f0a0fa528c0116c2f9a74df9aa9966a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29121bd2f0a0fa528c0116c2f9a74df9aa9966a0..pull/459949/head))
Merge: [`0618093bb4701c6a16ea6229c58dc63852fbafef`](https://github.com/NixOS/nixpkgs/commit/0618093bb4701c6a16ea6229c58dc63852fbafef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19202578706

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459949-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lgzpiy12bmcfdms53hgx8bjsrn17284w-treemd-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459949-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8x687is552znaf4wbxrhirxqd5jxg2c3-treemd-0.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459949-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y00pm3qh033przlyrzh4vbjj4i55fv6p-treemd-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459949-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04a43l2ywknibwd741sp0042s4fzvgj7-treemd-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
