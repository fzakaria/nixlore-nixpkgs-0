From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: 0.18.0 -> 0.19.0
Date: Fri, 27 Nov 2026 04:17:13 +0000
Message-ID: <593861.c7209675090@nixpkgs.nixlore.dev>
In-Reply-To: <593861@nixpkgs.nixlore.dev>
References: <593861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593861#issuecomment-7209675090
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593861`
Commit: [`808fc739dbdaa55978549c20241bcdb309e92876`](https://github.com/NixOS/nixpkgs/commit/808fc739dbdaa55978549c20241bcdb309e92876) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/808fc739dbdaa55978549c20241bcdb309e92876..pull/593861/head))
Merge: [`1433fe07fd7f10fdca56dd322bf797aab021219f`](https://github.com/NixOS/nixpkgs/commit/1433fe07fd7f10fdca56dd322bf797aab021219f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938143977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vpjhjaapv2isy71glcks1svag5j3j0x-rgl-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nqjrhczxygl43lc8cj29rybfjy8hzmj-rgl-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzrhbnsbna43dxbp4zv6rqkmfckdlnib-rgl-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rgl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rgl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rgl
