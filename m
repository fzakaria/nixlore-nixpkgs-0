From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: 0.39.1 -> 0.46.0
Date: Mon, 26 Oct 2026 21:55:19 +0000
Message-ID: <562768.c6428263226@nixpkgs.nixlore.dev>
In-Reply-To: <562768@nixpkgs.nixlore.dev>
References: <562768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562768#issuecomment-6428263226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562768`
Commit: [`794e153f1e401ff1ee06abb143a608077c93cefb`](https://github.com/NixOS/nixpkgs/commit/794e153f1e401ff1ee06abb143a608077c93cefb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/794e153f1e401ff1ee06abb143a608077c93cefb..pull/562768/head))
Merge: [`3efac469fc64ed2914f4ca26b0171dd522f22983`](https://github.com/NixOS/nixpkgs/commit/3efac469fc64ed2914f4ca26b0171dd522f22983)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404477215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lyldhllr1vfkc9za6nb6ypf9xz0n1q1-gg-0.46.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05ss0v31jv3vdnf58yz7kmi2rb82dp3z-gg-0.46.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ljfmd798pjw1i7h27vcyllx92gz4nsa-gg-0.46.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gg-jj

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gg-jj

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gg-jj
