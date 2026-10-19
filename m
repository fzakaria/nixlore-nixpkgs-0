From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.swanstation: 0-unstable-2026-10-08 -> 0-unstable-2026-10-15
Date: Mon, 19 Oct 2026 10:28:30 +0000
Message-ID: <575833.c6265117760@nixpkgs.nixlore.dev>
In-Reply-To: <575833@nixpkgs.nixlore.dev>
References: <575833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575833#issuecomment-6265117760
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575833`
Commit: [`0a3b4480106663e362e8071f142dc368ac041fc8`](https://github.com/NixOS/nixpkgs/commit/0a3b4480106663e362e8071f142dc368ac041fc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a3b4480106663e362e8071f142dc368ac041fc8..pull/575833/head))
Merge: [`648a280dde4e17f97a6379d3844721289a51d1a9`](https://github.com/NixOS/nixpkgs/commit/648a280dde4e17f97a6379d3844721289a51d1a9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39233148885/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vgdz06z6qrnsvg9nv2vaj41jb2r67yaq-retroarch-with-cores-1.22.2 \
  /nix/store/xw1csvm5ngrkh23kra3afz3fwlprar46-retroarch-with-cores-1.22.2 \
  /nix/store/l3j2pqqd57mjxj8pyi7ckszn89jz1r5l-libretro-swanstation-0-unstable-2026-10-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46cafp8l8zsvp5gjwayakm15qvbixz0q-retroarch-with-cores-1.22.2 \
  /nix/store/yqi62sk9dchv9c548v1p4pb4ks9jccx8-retroarch-with-cores-1.22.2 \
  /nix/store/q24fi8ckgf2kni522majdpydnqz13jk0-libretro-swanstation-0-unstable-2026-10-15
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.swanstation
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.swanstation
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
