From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jawiki-all-titles-in-ns0: 0-unstable-2025-11-01 -> 0-unstable-2025-12-01
Date: Thu, 04 Dec 2025 21:07:12 +0000
Message-ID: <467905.c3614322390@nixpkgs.nixlore.dev>
In-Reply-To: <467905@nixpkgs.nixlore.dev>
References: <467905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467905#issuecomment-3614322390
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467905`
Commit: [`fa1c4b10cab807f4055c611cb7f5088162e6a091`](https://github.com/NixOS/nixpkgs/commit/fa1c4b10cab807f4055c611cb7f5088162e6a091) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa1c4b10cab807f4055c611cb7f5088162e6a091..pull/467905/head))
Merge: [`dc8fc2d6a90bfe445f3aba4ccf6a7733d01a0c65`](https://github.com/NixOS/nixpkgs/commit/dc8fc2d6a90bfe445f3aba4ccf6a7733d01a0c65)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/19941494984

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467905-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/g4yh2pb6p9dlvzia2swk0m0cb8zbi894-fcitx5-mozc-2.30.5544.102 \
  /nix/store/f8jfv92jlm8g4wwvfhs0rqihaz8dqar0-mozc-2.30.5544.102
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467905-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467905-aarch64-darwin \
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
