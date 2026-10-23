From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Fri, 23 Oct 2026 17:49:10 +0000
Message-ID: <576868.c6371194132@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6371194132
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576868`
Commit: [`35c0541fefba92073258e41220e022f1eb178a66`](https://github.com/NixOS/nixpkgs/commit/35c0541fefba92073258e41220e022f1eb178a66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35c0541fefba92073258e41220e022f1eb178a66..pull/576868/head))
Merge: [`c66a9104cd31b35a324117ae2191836cefce04cc`](https://github.com/NixOS/nixpkgs/commit/c66a9104cd31b35a324117ae2191836cefce04cc)

Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/39996598950/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/fhr3cb18n9vbqg6yaqn59qx4ca8l6cw1-siyuan-3.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/f51vzpnxcv284nrjz2lapxymd40avjbq-siyuan-3.8.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/i2n3h08y9qviypc8bdcli0jk3g3kizd8-siyuan-3.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- siyuan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- siyuan
