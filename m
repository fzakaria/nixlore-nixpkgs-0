From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: modernize
Date: Thu, 23 Jul 2026 17:39:07 +0000
Message-ID: <543712.c5061504028@nixpkgs.nixlore.dev>
In-Reply-To: <543712@nixpkgs.nixlore.dev>
References: <543712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543712#issuecomment-5061504028
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 543712`
Commit: [`73c0a1b3237e9682c5342d6880417d535ac64d13`](https://github.com/NixOS/nixpkgs/commit/73c0a1b3237e9682c5342d6880417d535ac64d13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73c0a1b3237e9682c5342d6880417d535ac64d13..pull/543712/head))
Merge: [`530243d0c902b09a30bfd9fb0df6b744695e670c`](https://github.com/NixOS/nixpkgs/commit/530243d0c902b09a30bfd9fb0df6b744695e670c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/30029948517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/z0yfm6pfk2sn03gznd78k20px4v5dssz-esh-0.1.1 \
  /nix/store/379micfqc47y5ckssn5i8ldrybcak825-yadm-3.5.0 \
  /nix/store/5d4p6zvaw2i8kmrnaz29wrbwnkxva8am-yadm-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xp2fx69n1j11p41hk3vk6dkngkan6l7h-yadm-3.5.0 \
  /nix/store/z8i5vg29g2jbwa46v5zxbq1nwgmh68b5-esh-0.1.1 \
  /nix/store/g563lafzafd1yzi7qr6bfkz4gf9cm5qp-yadm-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wv7kgq8xpr3w06c5q59darkcflrfbcrc-yadm-3.5.0 \
  /nix/store/rjmqa806hxfq6nw66xaspkd3hya8jdi5-esh-0.1.1 \
  /nix/store/3546d81qd8mkrd1vcyk2rk6vdq5glziz-yadm-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- esh
- yadm
- yadmMinimal

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- esh
- yadm
- yadmMinimal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- esh
- yadm
- yadmMinimal
