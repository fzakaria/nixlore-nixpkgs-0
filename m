From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.dolphin: 0-unstable-2026-10-11 -> 0-unstable-2026-10-23
Date: Sun, 25 Oct 2026 00:56:50 +0000
Message-ID: <577813.c6391667382@nixpkgs.nixlore.dev>
In-Reply-To: <577813@nixpkgs.nixlore.dev>
References: <577813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577813#issuecomment-6391667382
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577813`
Commit: [`043413c8217b236d6ce1b55f7e60f1b51d4b1905`](https://github.com/NixOS/nixpkgs/commit/043413c8217b236d6ce1b55f7e60f1b51d4b1905) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/043413c8217b236d6ce1b55f7e60f1b51d4b1905..pull/577813/head))
Merge: [`3d4ae4e8c7f16b64acaf86d3b8cde8c9b0262031`](https://github.com/NixOS/nixpkgs/commit/3d4ae4e8c7f16b64acaf86d3b8cde8c9b0262031)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143553687/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fk610ffdl3igdw4mak572mc13b6kjkmw-retroarch-with-cores-1.22.2 \
  /nix/store/i9sprms7fq7w5ycplx21pawqwk4lqc5f-retroarch-with-cores-1.22.2 \
  /nix/store/vn3h6wglp5ffl97s34sifwbwggk5q6rk-libretro-dolphin-0-unstable-2026-10-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yl4vdycgvkd8fhfyyfyrh2dsi0nmbgid-retroarch-with-cores-1.22.2 \
  /nix/store/g4i4bci2g643761j6k9a9qiir9gscb9g-libretro-dolphin-0-unstable-2026-10-23 \
  /nix/store/g0yf17q2pq8hpdib11xd4zs83aspy84x-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-full
- retroarch-free

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-free
- retroarch-full
