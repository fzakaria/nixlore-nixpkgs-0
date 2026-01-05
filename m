From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jawiki-all-titles-in-ns0: 0-unstable-2025-12-01 -> 0-unstable-2026-01-01
Date: Mon, 05 Jan 2026 19:35:13 +0000
Message-ID: <477184.c3711822806@nixpkgs.nixlore.dev>
In-Reply-To: <477184@nixpkgs.nixlore.dev>
References: <477184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477184#issuecomment-3711822806
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477184`
Commit: [`10923dd66dee4cfca95b7a2acf04a17447cadd22`](https://github.com/NixOS/nixpkgs/commit/10923dd66dee4cfca95b7a2acf04a17447cadd22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10923dd66dee4cfca95b7a2acf04a17447cadd22..pull/477184/head))
Merge: [`af3bba216f7f06ec34cd0438345e0fad548aa6d9`](https://github.com/NixOS/nixpkgs/commit/af3bba216f7f06ec34cd0438345e0fad548aa6d9)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/20726111638

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477184-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/22ykqa8avgwgg9k4w785q533a0snfcrl-fcitx5-mozc-2.30.5544.102 \
  /nix/store/rslf1xciyplhdiqawa7lifczv24mm64b-mozc-2.30.5544.102
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477184-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/5v1gm49i2r8gi92nnrbwmlvqnrgnz2fj-fcitx5-mozc-2.30.5544.102 \
  /nix/store/vqi97w6qcp39l25s8vfisw24b5syws49-mozc-2.30.5544.102
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477184-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477184-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fcitx5-mozc-ut
- mozc-ut (ibus-engines.mozc-ut)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fcitx5-mozc-ut
- mozc-ut (ibus-engines.mozc-ut)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
