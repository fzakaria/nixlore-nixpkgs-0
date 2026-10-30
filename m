From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.troposphere: 4.10.2 -> 4.11.1
Date: Fri, 30 Oct 2026 18:24:57 +0000
Message-ID: <566968.c6530397457@nixpkgs.nixlore.dev>
In-Reply-To: <566968@nixpkgs.nixlore.dev>
References: <566968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566968#issuecomment-6530397457
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 566968`
Commit: [`6c96c5d24cf96b4ea9721160b68f3141cfe80513`](https://github.com/NixOS/nixpkgs/commit/6c96c5d24cf96b4ea9721160b68f3141cfe80513) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c96c5d24cf96b4ea9721160b68f3141cfe80513..pull/566968/head))
Merge: [`c91419e8698dd3768e13b1d67f64cc5ae2fa3dbb`](https://github.com/NixOS/nixpkgs/commit/c91419e8698dd3768e13b1d67f64cc5ae2fa3dbb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41104674899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gmsrqzvdqxqfq311x9wppnp2znwjadyw-python3.13-troposphere-4.11.1-dist \
  /nix/store/61s5r9zbm0739ksrfvs65dmd7rals190-python3.13-troposphere-4.11.1 \
  /nix/store/iv1y6qa9ykf7ja73yw7wq60qmlbsplpd-python3.14-troposphere-4.11.1 \
  /nix/store/4y1sxvviffv2ixyv0dll49s537df0pcd-python3.14-troposphere-4.11.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mx5lvj4d357wy40nncgxvsgnmcgwc1s4-python3.14-troposphere-4.11.1 \
  /nix/store/50xji7cabcbh3slvmw6a2xkj8ax68p2y-python3.14-troposphere-4.11.1-dist \
  /nix/store/4dka961943glbrg6l6qdmfdy47zz9bvq-python3.13-troposphere-4.11.1-dist \
  /nix/store/2jpy98dip4z8819fd9ycr348lq6ykr2a-python3.13-troposphere-4.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g35c8dxbs9s2ri7rc0s2apgkm7rbyyy4-python3.14-troposphere-4.11.1 \
  /nix/store/jskzbp7jlnqg45aj0swx7ni2hpdmj63i-python3.14-troposphere-4.11.1-dist \
  /nix/store/58cr55gh72kvpx1v7hrvj5bp5y6ad1yc-python3.13-troposphere-4.11.1-dist \
  /nix/store/5jvwagjdj9sjfirs3d4i45j7zpj71jdi-python3.13-troposphere-4.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.troposphere
- python314Packages.troposphere

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.troposphere
- python314Packages.troposphere

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.troposphere
- python314Packages.troposphere
