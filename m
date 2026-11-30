From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 0-unstable-2026-11-05 -> 0-unstable-2026-11-24
Date: Mon, 30 Nov 2026 00:15:17 +0000
Message-ID: <595151.c7265104041@nixpkgs.nixlore.dev>
In-Reply-To: <595151@nixpkgs.nixlore.dev>
References: <595151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595151#issuecomment-7265104041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595151`
Commit: [`7b7c4c4f175571243099cbb5b9b1153f66fe20b2`](https://github.com/NixOS/nixpkgs/commit/7b7c4c4f175571243099cbb5b9b1153f66fe20b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b7c4c4f175571243099cbb5b9b1153f66fe20b2..pull/595151/head))
Merge: [`903ecfc83650681cef65d6cfede0af5fefe40181`](https://github.com/NixOS/nixpkgs/commit/903ecfc83650681cef65d6cfede0af5fefe40181)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46327057215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6s2675jlgjhlk7zk5icbrwyrraivkmb-sunxi-tools-0-unstable-2026-11-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46bhyfhl9p6pb5542zyp14c8mi6jdcj3-sunxi-tools-0-unstable-2026-11-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7y0qnc2xmarjh9c9aq0pj199i6wd43a9-sunxi-tools-0-unstable-2026-11-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sunxi-tools
