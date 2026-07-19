From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.5 -> 1.5.6
Date: Sun, 19 Jul 2026 05:58:01 +0000
Message-ID: <543418.c5014625192@nixpkgs.nixlore.dev>
In-Reply-To: <543418@nixpkgs.nixlore.dev>
References: <543418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543418#issuecomment-5014625192
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543418`
Commit: [`e4378c08cc72a70d162338ea60930434477982a3`](https://github.com/NixOS/nixpkgs/commit/e4378c08cc72a70d162338ea60930434477982a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4378c08cc72a70d162338ea60930434477982a3..pull/543418/head))
Merge: [`8f108efafdd01c541b047c5c59044733ef70899f`](https://github.com/NixOS/nixpkgs/commit/8f108efafdd01c541b047c5c59044733ef70899f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29675520654/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zr5r7mdfs2lm82y066lsjad6shsza1by-apkleaks-2.6.3 \
  /nix/store/mdi4xn1d7y222mzary0sxjx93vai283r-apkleaks-2.6.3-dist \
  /nix/store/yjrb7bpb8mgq6rlxylw1679pbq6w33sd-jadx-1.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/7m09fjqnry072w2pcaca2dzinpi7r15i-apkleaks-2.6.3-dist \
  /nix/store/z5sg5y74aqws14m73g9cq74syii8v4ha-apkleaks-2.6.3 \
  /nix/store/kbsi4lwpf50j9ljmiag1hdkvry1jslq5-jadx-1.5.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- apkleaks
- jadx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- apkleaks
- jadx

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- apkleaks
- jadx
