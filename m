From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.139.0 -> 1.140.0
Date: Sat, 07 Feb 2026 06:00:33 +0000
Message-ID: <487515.c3863676945@nixpkgs.nixlore.dev>
In-Reply-To: <487515@nixpkgs.nixlore.dev>
References: <487515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487515#issuecomment-3863676945
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487515`
Commit: [`bff687b24ef3a76c0cde3efd5baa5e4f2cfcd0b5`](https://github.com/NixOS/nixpkgs/commit/bff687b24ef3a76c0cde3efd5baa5e4f2cfcd0b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bff687b24ef3a76c0cde3efd5baa5e4f2cfcd0b5..pull/487515/head))
Merge: [`279bb18c68520e3520d12751ae05f53eb2079bff`](https://github.com/NixOS/nixpkgs/commit/279bb18c68520e3520d12751ae05f53eb2079bff)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/21770982882

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487515-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/df732h422kc82f70y7kp99sijsgzj392-circt-1.140.0 \
  /nix/store/pp8f4q04iwfsliiz0szvz9066xxg3iwd-circt-1.140.0-dev \
  /nix/store/p4j6nzs394krm0jvfwv7v7d693qypzs4-circt-1.140.0-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487515-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/xf3c0w4nbqk7al38d7g9v1bgvdkvlb83-circt-1.140.0 \
  /nix/store/z10hqcvcrgszxigpqibh4bd1qxpd13d9-circt-1.140.0-dev \
  /nix/store/i2w4597s6h60w6wa1yidy8162aw311r7-circt-1.140.0-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487515-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/fb96swmfap0smpcn2w5sml7y28b23ckd-circt-1.140.0 \
  /nix/store/lanm3721ls801nxg39af0dqah643c05q-circt-1.140.0-dev \
  /nix/store/7ypqcclavk6hdnccv0w0byspmxck9ddk-circt-1.140.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487515-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/wk59k9l0yyj8ds9iqp335007jcpj2p7q-circt-1.140.0 \
  /nix/store/p38wps8xqcam9ncpwkq5ykgw9scgsxzq-circt-1.140.0-dev \
  /nix/store/ssf3r2dpkb5hgqwjnvp5qx3mbw74b0r5-circt-1.140.0-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib
