From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: 4.1.4 -> 4.1.5
Date: Fri, 30 Oct 2026 06:24:28 +0000
Message-ID: <579074.c6516449505@nixpkgs.nixlore.dev>
In-Reply-To: <579074@nixpkgs.nixlore.dev>
References: <579074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579074#issuecomment-6516449505
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579074`
Commit: [`d74f88548ea089ae2c8da8d3384100afa52d9702`](https://github.com/NixOS/nixpkgs/commit/d74f88548ea089ae2c8da8d3384100afa52d9702) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d74f88548ea089ae2c8da8d3384100afa52d9702..pull/579074/head))
Merge: [`f017443d2899665751ef38669efa6e05164be550`](https://github.com/NixOS/nixpkgs/commit/f017443d2899665751ef38669efa6e05164be550)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013647900/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2i61sl2sbrwypsbjynzqdwz9k8bk11m4-streamdeck-ui-4.1.5 \
  /nix/store/g34cy81mr5mv42gvk47gs9ky1mbmclkf-streamdeck-ui-4.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x2nhykwh35xv522mxn0mz6s5mk1c1ab-streamdeck-ui-4.1.5-dist \
  /nix/store/2yji684lphy2ph3ac9hi5nn425z81m6y-streamdeck-ui-4.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- streamdeck-ui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- streamdeck-ui
