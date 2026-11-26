From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.10.13 -> 0.10.14
Date: Thu, 26 Nov 2026 23:17:48 +0000
Message-ID: <593864.c7205421880@nixpkgs.nixlore.dev>
In-Reply-To: <593864@nixpkgs.nixlore.dev>
References: <593864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593864#issuecomment-7205421880
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 593864`
Commit: [`2aa29e68c74bba5d0972d72b10187c9db7cc9db9`](https://github.com/NixOS/nixpkgs/commit/2aa29e68c74bba5d0972d72b10187c9db7cc9db9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2aa29e68c74bba5d0972d72b10187c9db7cc9db9..pull/593864/head))
Merge: [`0f2f20392cb15e6f837aa4475b57b67c3641df50`](https://github.com/NixOS/nixpkgs/commit/0f2f20392cb15e6f837aa4475b57b67c3641df50)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/45909497832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0b3rccc23d413ggsli3nsi2s595i3638-jjui-0.10.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/hsh72xx3plwz247lm8avc4wnqm8x5kl9-jjui-0.10.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3j5qyj2sz7acd6kjw88brn6djx06fhqi-jjui-0.10.14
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
