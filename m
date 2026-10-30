From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdevelop: 5.6.284 -> 5.6.285
Date: Fri, 30 Oct 2026 07:27:59 +0000
Message-ID: <580100.c6517366370@nixpkgs.nixlore.dev>
In-Reply-To: <580100@nixpkgs.nixlore.dev>
References: <580100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580100#issuecomment-6517366370
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580100`
Commit: [`2b7430b964dee5499bfc896963c863d2f130af90`](https://github.com/NixOS/nixpkgs/commit/2b7430b964dee5499bfc896963c863d2f130af90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b7430b964dee5499bfc896963c863d2f130af90..pull/580100/head))
Merge: [`a329f129fd4be128db463fc762b91c7c1ade04db`](https://github.com/NixOS/nixpkgs/commit/a329f129fd4be128db463fc762b91c7c1ade04db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019841970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c40sim59sg1yivhpppc0yldbknvqrwf-gdevelop-5.6.285
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwgzwj2cna0jhhdl7ap44ggsbp6a1xw8-gdevelop-5.6.285
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gdevelop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gdevelop
