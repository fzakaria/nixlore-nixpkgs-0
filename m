From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.ppsspp: 0-unstable-2026-11-19 -> 0-unstable-2026-11-30
Date: Mon, 30 Nov 2026 20:53:04 +0000
Message-ID: <595668.c7291604083@nixpkgs.nixlore.dev>
In-Reply-To: <595668@nixpkgs.nixlore.dev>
References: <595668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595668#issuecomment-7291604083
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595668`
Commit: [`5cdbde88cecaba5362a9e5e09546e780e220a71a`](https://github.com/NixOS/nixpkgs/commit/5cdbde88cecaba5362a9e5e09546e780e220a71a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cdbde88cecaba5362a9e5e09546e780e220a71a..pull/595668/head))
Merge: [`00b1a56bd0de3a07cc7f5e144437942d3accd7cf`](https://github.com/NixOS/nixpkgs/commit/00b1a56bd0de3a07cc7f5e144437942d3accd7cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46498016116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w77v9hx01bpmxci80rqg3q1hnd96cxc6-retroarch-with-cores-1.22.2 \
  /nix/store/rmihk79nspmcvbv7a1qwi0n7bcri1j5h-retroarch-with-cores-1.22.2 \
  /nix/store/32vr738p9cxw63zpqyiyymcv98j8z6id-libretro-ppsspp-0-unstable-2026-11-30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wv9griqsn6yaf6rzpbk2sph6lv7zxgy-retroarch-with-cores-1.22.2 \
  /nix/store/bp2bzldh27xg0pp61hhc6c8v2sdj383m-libretro-ppsspp-0-unstable-2026-11-30 \
  /nix/store/hnn6zv9p3if9hdc1n6061z2qarl0c7dv-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.ppsspp
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.ppsspp
- retroarch-full
- retroarch-free
