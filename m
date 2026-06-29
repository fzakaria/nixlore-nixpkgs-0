From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] comlsldd: init at 0-unstable-2026-06-27
Date: Mon, 29 Jun 2026 22:06:37 +0000
Message-ID: <536218.c4837649499@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218#issuecomment-4837649499
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536218`
Commit: [`636c203c0fcef3e9fc2ef4246123102b13ef9ad2`](https://github.com/NixOS/nixpkgs/commit/636c203c0fcef3e9fc2ef4246123102b13ef9ad2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/636c203c0fcef3e9fc2ef4246123102b13ef9ad2..pull/536218/head))
Merge: [`421e793039794f30d0b1e8f8b5dc685d2f1ccf2e`](https://github.com/NixOS/nixpkgs/commit/421e793039794f30d0b1e8f8b5dc685d2f1ccf2e)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28405267991/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/h954j7rn8mzpw71qrwz8wwmf3absxz1c-python3.13-pylsl-1.18.1 \
  /nix/store/adfqml34j1snlsd2bs8n4k2h4alv9cmx-python3.14-pylsl-1.18.1-dist \
  /nix/store/hs1km2wqjazpdid3nxs4lvw4mz9s1rwn-liblsl-1.17.7-unstable-2026-06-17 \
  /nix/store/36hcqpbj6fcrgmxgzayd809ddm888yj7-liblsl-1.17.7-unstable-2026-06-17-debug \
  /nix/store/nndkzpii0153bz2wkksdzf6g7mglp5rn-python3.14-pylsl-1.18.1 \
  /nix/store/m8c8gif9jgf6zx3fw67nbassix850ngd-python3.13-pylsl-1.18.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/i3fj3hv592kqmcax3x75kiz80irwrc51-liblsl-1.17.7-unstable-2026-06-17 \
  /nix/store/cmamy3jvx7biiqrnda1x1nvxa0mwzdv0-python3.14-pylsl-1.18.1 \
  /nix/store/363vin8q5lbhmgp6926c24ccbf1jkx3b-python3.13-pylsl-1.18.1 \
  /nix/store/9wwlif3ga1l634vlhr004q59aqrh3g2n-python3.13-pylsl-1.18.1-dist \
  /nix/store/6rayhvss41w56yv435jv77qgxp5hlj1v-python3.14-pylsl-1.18.1-dist \
  /nix/store/cnq9rxsbbzn8yy4j5grwbsxlj79frcig-liblsl-1.17.7-unstable-2026-06-17-debug
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/xk8v0xzb8vz43ldvm0rrkpq31ic6va6g-comlsldd-0-unstable-2026-06-29 \
  /nix/store/yzw1z8hwpy2nj6fg1y11zj2vqy8x900a-liblsl-1.17.7-unstable-2026-06-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/kvrravdh73y81yj57ki6103wgg43xy9n-comlsldd-0-unstable-2026-06-29 \
  /nix/store/fdvjdfaw162a03a7ia535r393c5v77m1-liblsl-1.17.7-unstable-2026-06-17
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- comlsldd

  :white_check_mark: 3 packages built:

- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- comlsldd

  :white_check_mark: 3 packages built:

- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pylsl
- python314Packages.pylsl

  :white_check_mark: 2 packages built:

- comlsldd
- liblsl

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pylsl
- python314Packages.pylsl

  :white_check_mark: 2 packages built:

- comlsldd
- liblsl
