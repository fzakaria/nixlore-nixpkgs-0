From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vermin: 1.8.0 -> 1.9.2
Date: Sun, 25 Oct 2026 09:11:44 +0000
Message-ID: <578220.c6395793038@nixpkgs.nixlore.dev>
In-Reply-To: <578220@nixpkgs.nixlore.dev>
References: <578220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578220#issuecomment-6395793038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578220`
Commit: [`8aacaad0740545770672c95d33df09bc1fe87b36`](https://github.com/NixOS/nixpkgs/commit/8aacaad0740545770672c95d33df09bc1fe87b36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8aacaad0740545770672c95d33df09bc1fe87b36..pull/578220/head))
Merge: [`9da45690d3395c9edc9173bbefaeae00a1624471`](https://github.com/NixOS/nixpkgs/commit/9da45690d3395c9edc9173bbefaeae00a1624471)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40178585814/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsy06qkr4yi3kd1mn05hk4x634vimb8p-vermin-1.9.2-dist \
  /nix/store/2x1781lpabi6c3yp169h2lv1jq1z2i99-vermin-1.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zg625dziy12k5xd51b9wny3z2lp78w9y-vermin-1.9.2 \
  /nix/store/2hw7papsqmf5qnbzij8d35fnbnxr5gwm-vermin-1.9.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/raqzax75pa7ddmdvssjmv22yalxc4p06-vermin-1.9.2 \
  /nix/store/06gfpsc3z66j8g93s5nc45qbhd7yrni0-vermin-1.9.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vermin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vermin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vermin
