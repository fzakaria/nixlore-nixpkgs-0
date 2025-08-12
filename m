From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: Fix build on aarch64
Date: Tue, 12 Aug 2025 16:25:23 +0000
Message-ID: <433120.c3180127531@nixpkgs.nixlore.dev>
In-Reply-To: <433120@nixpkgs.nixlore.dev>
References: <433120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433120#issuecomment-3180127531
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433120`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16914560978

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433120-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rsl5vxxlv6dx61b5c846ga2rx7c2w18c-blink-qt-6.0.4 \
  /nix/store/1hlpkr9dw2rhk0nmph03jw6rlj2qy71l-blink-qt-6.0.4-dist \
  /nix/store/32nldrwdjrbhiv1yinkzpphkxy71c2b7-python3.12-python3-sipsimple-5.3.3.2 \
  /nix/store/sq1fcj6jp0f5hm0vxcy0wchawkhy4z90-python3.12-python3-sipsimple-5.3.3.2-dist \
  /nix/store/bqk14b1cpcjdvnapwqwjv02vwsw458lh-python3.13-python3-sipsimple-5.3.3.2 \
  /nix/store/kq913vcxi5dpcvmnz60rxpa66na9v8cv-python3.13-python3-sipsimple-5.3.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433120-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/v3y0srgp4dbgals8xh305f1k00h6iclp-blink-qt-6.0.4 \
  /nix/store/vrycbfy1k1bfb92h3nwf9gcr5kgmi2kb-blink-qt-6.0.4-dist \
  /nix/store/bads9v8hxsj2hpy03rvwlq3pnxd020bn-python3.12-python3-sipsimple-5.3.3.2 \
  /nix/store/s23ya3866g0632hz0kf2i9wnafx47254-python3.12-python3-sipsimple-5.3.3.2-dist \
  /nix/store/zvyp4j5da2xv2637ryjhrc4k97fw9yig-python3.13-python3-sipsimple-5.3.3.2 \
  /nix/store/v7b2ywqndvpnsdv5i2z7k93bsffgga02-python3.13-python3-sipsimple-5.3.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- blink-qt
- blink-qt.dist
- python312Packages.sipsimple
- python312Packages.sipsimple.dist
- python313Packages.sipsimple
- python313Packages.sipsimple.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- blink-qt
- blink-qt.dist
- python312Packages.sipsimple
- python312Packages.sipsimple.dist
- python313Packages.sipsimple
- python313Packages.sipsimple.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
