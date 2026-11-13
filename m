From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.10.12 -> 0.10.13
Date: Fri, 13 Nov 2026 08:14:52 +0000
Message-ID: <587546.c6847734155@nixpkgs.nixlore.dev>
In-Reply-To: <587546@nixpkgs.nixlore.dev>
References: <587546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587546#issuecomment-6847734155
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 587546`
Commit: [`19804be285d96156f1fd45cefe798dbafba2222c`](https://github.com/NixOS/nixpkgs/commit/19804be285d96156f1fd45cefe798dbafba2222c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19804be285d96156f1fd45cefe798dbafba2222c..pull/587546/head))
Merge: [`b9d5b09b30ec8a50a9bd1600361aa16fd05f10dc`](https://github.com/NixOS/nixpkgs/commit/b9d5b09b30ec8a50a9bd1600361aa16fd05f10dc)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/43390886935/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lxr34g90h099m0c3p7x2vi5rgaswjyhf-jjui-0.10.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2vapzwv5zq406wpabr54aq4fjnn6sldv-jjui-0.10.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3f1j6l1wm0k2k57w0rvz1qbqacj5kd67-jjui-0.10.13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jjui
