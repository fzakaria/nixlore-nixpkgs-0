From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melonds: 0-unstable-2026-07-19 -> 0-unstable-2026-11-15
Date: Mon, 16 Nov 2026 21:50:21 +0000
Message-ID: <589128.c6930442857@nixpkgs.nixlore.dev>
In-Reply-To: <589128@nixpkgs.nixlore.dev>
References: <589128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589128#issuecomment-6930442857
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589128`
Commit: [`a572e9662395d2de029192add9a8c888c031a42c`](https://github.com/NixOS/nixpkgs/commit/a572e9662395d2de029192add9a8c888c031a42c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a572e9662395d2de029192add9a8c888c031a42c..pull/589128/head))
Merge: [`f9913cb99e828cd367cb808fb2b43429c750e5c3`](https://github.com/NixOS/nixpkgs/commit/f9913cb99e828cd367cb808fb2b43429c750e5c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955772054/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2d1yy5f627x0nam9x97071sab6pw5gg-retroarch-with-cores-1.22.2 \
  /nix/store/qzvl5c07g4c6hr1w0v1n3pfq2ngyf6dy-retroarch-with-cores-1.22.2 \
  /nix/store/v1xbblrfs5db6bc2wy2xyhm5skc0c6a1-libretro-melonds-0-unstable-2026-11-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n50m39gfn3zcnv8fva8zbwqn3l1njlxk-libretro-melonds-0-unstable-2026-11-15 \
  /nix/store/c3mmhdblqv0y9ma5lqgdfwa2hh95hbhn-retroarch-with-cores-1.22.2 \
  /nix/store/6i15lkny1cddb612ldp82wqqp9q8pfn4-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.melonds
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.melonds
- retroarch-free
- retroarch-full
