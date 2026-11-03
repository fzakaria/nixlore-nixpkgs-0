From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.32.1 -> 0.32.2
Date: Tue, 03 Nov 2026 12:01:16 +0000
Message-ID: <580898.c6603249686@nixpkgs.nixlore.dev>
In-Reply-To: <580898@nixpkgs.nixlore.dev>
References: <580898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580898#issuecomment-6603249686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580898`
Commit: [`5d8aab8081aa16d011881d2108c0fb9f43c8b53b`](https://github.com/NixOS/nixpkgs/commit/5d8aab8081aa16d011881d2108c0fb9f43c8b53b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d8aab8081aa16d011881d2108c0fb9f43c8b53b..pull/580898/head))
Merge: [`845f2285e1ed4952e471b411ef5437b390f58776`](https://github.com/NixOS/nixpkgs/commit/845f2285e1ed4952e471b411ef5437b390f58776)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41628975028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prwn3ka14ky08519yl6p0x66g60ma17l-pkl-0.32.2 \
  /nix/store/xaz0szsjmiql500ixyvk6d63ws8rdic2-hk-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1a8rsjd5x7zmsjq8l313pyqdxp6756a0-hk-2.8.1 \
  /nix/store/clab239abhn3zs760jkycxnwyjw3z98x-pkl-0.32.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70gn3y89ndp67qm3cz94p7jydd06z3vl-hk-2.8.1 \
  /nix/store/77yqbnx1ak0hwr82kq7005pcgyalk474-pkl-0.32.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pkl
- hk

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pkl
- hk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hk
- pkl
