From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asana: 5.2.4 -> 5.5.1
Date: Sat, 31 Oct 2026 01:28:45 +0000
Message-ID: <531344.c6537174985@nixpkgs.nixlore.dev>
In-Reply-To: <531344@nixpkgs.nixlore.dev>
References: <531344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531344#issuecomment-6537174985
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 531344`
Commit: [`b65586f45058fc12691ccc40d20aa421c536fe00`](https://github.com/NixOS/nixpkgs/commit/b65586f45058fc12691ccc40d20aa421c536fe00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b65586f45058fc12691ccc40d20aa421c536fe00..pull/531344/head))
Merge: [`13d101cc42c8ffea0e838f948614f2ba41bb8a95`](https://github.com/NixOS/nixpkgs/commit/13d101cc42c8ffea0e838f948614f2ba41bb8a95)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41153379011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8wx4n75iccjg9f3yij3lr4axp8a9w02-python3.14-asana-5.4.0 \
  /nix/store/pxkvb6alp5il7rp5hxys3v7jsp029l5b-python3.13-asana-5.4.0 \
  /nix/store/j9lpcwh4f3s6id6gf4vgn44d0wgxi3yr-python3.14-asana-5.4.0-dist \
  /nix/store/h4f0fwvqzh518135gzs6x202ag936n4z-python3.13-asana-5.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qqf242pr9v45y35r6mn4cdcnxp78n8w-python3.14-asana-5.4.0 \
  /nix/store/g5h96rw3g8fdj83mglmik09vlkyap33n-python3.13-asana-5.4.0 \
  /nix/store/ppbgs5f0g51mnamqb7b84vwjidiwxbmg-python3.13-asana-5.4.0-dist \
  /nix/store/sbfqicfwf1gln5xgy279qgzzddfkcbzk-python3.14-asana-5.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpvj1h4h6kjrjizximvaz0552lcn9r5w-python3.14-asana-5.4.0 \
  /nix/store/w6ccxj3lyk73fs1sly7zc3ym3pv5ysj7-python3.14-asana-5.4.0-dist \
  /nix/store/wbgxmxz6lxy2aay9b26v9m57fsh9zd6j-python3.13-asana-5.4.0-dist \
  /nix/store/2waiqnd1k3jh9a1pb19wh8kcwjk62nqk-python3.13-asana-5.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.asana
- python313Packages.asana

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.asana
- python313Packages.asana

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.asana
- python314Packages.asana
