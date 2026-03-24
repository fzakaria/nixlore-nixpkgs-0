From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.disnake: fix build
Date: Tue, 24 Mar 2026 00:32:17 +0000
Message-ID: <502421.c4114597386@nixpkgs.nixlore.dev>
In-Reply-To: <502421@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421#issuecomment-4114597386
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502421`
Commit: [`47cde419adf22f385ac681c3a69e8a117a0ad93e`](https://github.com/NixOS/nixpkgs/commit/47cde419adf22f385ac681c3a69e8a117a0ad93e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47cde419adf22f385ac681c3a69e8a117a0ad93e..pull/502421/head))
Merge: [`feb55cdf20efdb8dd2ec4534f46b8a5c88af3bae`](https://github.com/NixOS/nixpkgs/commit/feb55cdf20efdb8dd2ec4534f46b8a5c88af3bae)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23466530102

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502421-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wp9z20lbjcrwi7zlkviaz85pskmaam35-python3.13-disnake-2.11.0 \
  /nix/store/331sn3jfydp5wnp3bqbw209ffpi8qd6b-python3.13-disnake-2.11.0-dist \
  /nix/store/lg858mrxv6ykcids7xc8dg9vnybvjq8d-python3.14-disnake-2.11.0 \
  /nix/store/h26rjp9jd4q3lh22nx2hpq53jimfnjgb-python3.14-disnake-2.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502421-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cak9sbv06bldn85b1fyhg4g0mv4cska2-python3.13-disnake-2.11.0 \
  /nix/store/ri8pf6wcbsfqmg1zpmlsksi0fjqhsl1n-python3.13-disnake-2.11.0-dist \
  /nix/store/bfqizvfsfr6wp6rwi0v7l797p64a6dnr-python3.14-disnake-2.11.0 \
  /nix/store/jr9vwb3ad5h4ylprdhz7d23hgbgg0bgr-python3.14-disnake-2.11.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502421-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0ixii7ma5kw44pppkw1i5brrsxbvszrz-python3.13-disnake-2.11.0 \
  /nix/store/sj5164yzi9633bg772cv8bby9n57yb3i-python3.13-disnake-2.11.0-dist \
  /nix/store/fg5j13daxx7lypaab2j45vc1w8n6wdi0-python3.14-disnake-2.11.0 \
  /nix/store/f7v5l4wldzlkd05a3bm9x53aljfmpjkq-python3.14-disnake-2.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502421-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1dkc0fqyzqzisdf16j8x7vzqmaa5rkdr-python3.13-disnake-2.11.0 \
  /nix/store/bkz5n67awdmpshas9ykmgm2nasajp0nk-python3.13-disnake-2.11.0-dist \
  /nix/store/7l60a6qylc8kkp3drbcjsf98w8da8w1x-python3.14-disnake-2.11.0 \
  /nix/store/9cm0z5savh5wdsxvmb0bm3kbb3v4y4ra-python3.14-disnake-2.11.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist
