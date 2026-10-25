From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhighscore: 0-unstable-2026-04-01 -> 0-unstable-2026-11-17
Date: Sun, 25 Oct 2026 04:01:18 +0000
Message-ID: <536193.c6393217268@nixpkgs.nixlore.dev>
In-Reply-To: <536193@nixpkgs.nixlore.dev>
References: <536193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536193#issuecomment-6393217268
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 536193`
Commit: [`97d9c87a05d897679b3e72dbfece89b542fd45ef`](https://github.com/NixOS/nixpkgs/commit/97d9c87a05d897679b3e72dbfece89b542fd45ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97d9c87a05d897679b3e72dbfece89b542fd45ef..pull/536193/head))
Merge: [`7de127f8f2a5a23c5ca7b4f4d8af076e46f0885b`](https://github.com/NixOS/nixpkgs/commit/7de127f8f2a5a23c5ca7b4f4d8af076e46f0885b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40159801553/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2hbvnqjd481a1n6qp5zycywqqfj57zn8-highscore-mgba-0-unstable-2026-06-19-dev \
  /nix/store/flkxbal7k5rb2rr4ahccrcn35y4109rr-highscore-gearsystem-0-unstable-2026-01-02 \
  /nix/store/yxpw8vdqlgw5ms2m4ar1wgbyqxy762jh-highscore-stella-0-unstable-2026-06-01 \
  /nix/store/x21nkc8x3ps4d6mn56fmdv75hdlwd5gb-highscore-mgba-0-unstable-2026-06-19-doc \
  /nix/store/z63fl6lbmpljf6w5d7szamj0b5fadd7k-libhighscore-0-unstable-2026-10-09 \
  /nix/store/2hxllw9yyc55pngni2lqsp8vvi84ykhw-highscore-desmume-0-unstable-2025-09-21 \
  /nix/store/8lyvg3r33r1wljlkbmibqy9pl9y1aknl-highscore-mgba-0-unstable-2026-06-19 \
  /nix/store/1ccsr91mr2xmpd6shdw4j0clai6qg7yb-highscore-blastem-0-unstable-2025-06-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilir164jnmfy24nqmwi1k9j2c71jbmfx-highscore-gearsystem-0-unstable-2026-01-02 \
  /nix/store/rv77ir2xbz8nbyljjzlr4k3pa485vc66-highscore-stella-0-unstable-2026-06-01 \
  /nix/store/mdir854bbrdnrc5y34b290xzf5rnz2cx-highscore-mgba-0-unstable-2026-06-19-doc \
  /nix/store/42hi8rjb90ry6r5vj5waxs18qxir4nnk-highscore-mgba-0-unstable-2026-06-19-dev \
  /nix/store/fmn98c1sb8msck9bpap21jczg3y6ph4b-highscore-desmume-0-unstable-2025-09-21 \
  /nix/store/xq2h24rz4zk772jpcw2q34f0lm3dygii-highscore-mgba-0-unstable-2026-06-19 \
  /nix/store/a2lzn2wy1xn7dy4q46x38p8cfcsgwls7-libhighscore-0-unstable-2026-10-09
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- highscore-bsnes
- highscore-mednafen
- highscore-mupen64plus
- highscore-nestopia
- highscore-prosystem
- highscore-sameboy
- highscore-unwrapped
- highscore

  :white_check_mark: 6 packages built:

- highscore-blastem
- highscore-gearsystem
- highscore-mgba
- highscore-stella
- highscore-desmume
- libhighscore

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- highscore-bsnes
- highscore-mednafen
- highscore-nestopia
- highscore-prosystem
- highscore-sameboy
- highscore-unwrapped
- highscore

  :white_check_mark: 5 packages built:

- highscore-gearsystem
- highscore-mgba
- highscore-stella
- highscore-desmume
- libhighscore
