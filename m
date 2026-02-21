From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.macholib: 1.16.3 -> 1.16.4
Date: Sat, 21 Feb 2026 17:21:31 +0000
Message-ID: <465091.c3939121692@nixpkgs.nixlore.dev>
In-Reply-To: <465091@nixpkgs.nixlore.dev>
References: <465091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465091#issuecomment-3939121692
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465091`
Commit: [`69b44c962d92bc1126c1578cbedda7327a9a0540`](https://github.com/NixOS/nixpkgs/commit/69b44c962d92bc1126c1578cbedda7327a9a0540) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69b44c962d92bc1126c1578cbedda7327a9a0540..pull/465091/head))
Merge: [`6fd9ec6e7bdd96f2b04591f5d7df1fb1892dc9fb`](https://github.com/NixOS/nixpkgs/commit/6fd9ec6e7bdd96f2b04591f5d7df1fb1892dc9fb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22260772987

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465091-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q20sgcpq4n69px7yxxqfs4jql5g9h6bc-friture-0.54 \
  /nix/store/d4kg7p3a9nsbm71n688k4bypj18wih95-friture-0.54-dist \
  /nix/store/vhchz2724z6zym407rppp63k28psr9r4-pixelflasher-8.14.3.1 \
  /nix/store/038a28dqi2nasdrrm2ndqgkpxgkks50r-pyfa-2.65.4 \
  /nix/store/8xjrydzipz4vr141kn1ns0a44a3r4vd4-python3.13-macholib-1.16.4 \
  /nix/store/7d3qh8d9zm2cb8s0wqd60m9rr1jq25gd-python3.13-macholib-1.16.4-dist \
  /nix/store/diwdyh6l83hnyk29y6yxa6rq31fv9hap-python3.13-pyinstaller-6.15.0 \
  /nix/store/dcpc4yslninhrk2zha0wibi2yhgy5ck0-python3.13-pyinstaller-6.15.0-dist \
  /nix/store/ilfll8h96si39fnny1j5bzzx7whkkhid-python3.14-macholib-1.16.4 \
  /nix/store/i4r2xb356bgh7hz5z7m7zdwxbqqx3158-python3.14-macholib-1.16.4-dist \
  /nix/store/rpv93hdqsdccy5lglmhnd9dyvhbpihnb-python3.14-pyinstaller-6.15.0 \
  /nix/store/mcwd2sqpkhxaikqnyxphlg5jkv80mh0j-python3.14-pyinstaller-6.15.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465091-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/39gpc9dzlsmqbrzvfaanwx676yq77pb5-friture-0.54 \
  /nix/store/g3xqi17xshnj507zi6ijpfrf8jnm6w2c-friture-0.54-dist \
  /nix/store/n1i1yx99zx923nxppgjz9b4r09hijs5r-pixelflasher-8.14.3.1 \
  /nix/store/c7wwrgmib9f69zygdv3n999mm1fvdy8n-pyfa-2.65.4 \
  /nix/store/fb5hhrhbpwhrvnylvam0jjs70ln6x5cx-python3.13-macholib-1.16.4 \
  /nix/store/c82s3msjjqd92zgxm6glsq0vggqwgi5v-python3.13-macholib-1.16.4-dist \
  /nix/store/s51mss0irmd8kbfs91wj7x6qp4jvw0l7-python3.13-pyinstaller-6.15.0 \
  /nix/store/j3lb0mx5i93cvadfdnmxb8dk6rjf7gvp-python3.13-pyinstaller-6.15.0-dist \
  /nix/store/zqzks2ldik722iwnrikawjicg6yw6vlz-python3.14-macholib-1.16.4 \
  /nix/store/vqbaymq1s4bra0hq49h4vgf3180s74da-python3.14-macholib-1.16.4-dist \
  /nix/store/hnv2vpqx9s6cnq4crzchg02d00s1kbhg-python3.14-pyinstaller-6.15.0 \
  /nix/store/yhdsxsyg8z6i47pzv8524ciifgfsjsvj-python3.14-pyinstaller-6.15.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465091-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/79nil42hn4h23zvsgciy57nqim50jj1c-python3.13-macholib-1.16.4 \
  /nix/store/s20365llqrp67z91slbci8d4pjh3yxb7-python3.13-macholib-1.16.4-dist \
  /nix/store/x7dz7wfkc5r3gq0781zhg1zinm96xxg7-python3.13-pyinstaller-6.15.0 \
  /nix/store/x8hzszw1aqglxqaajb5cl7wi90szqz9c-python3.13-pyinstaller-6.15.0-dist \
  /nix/store/gwc7l1xzdr4mhm7j0yfqp01454s65pd6-python3.14-macholib-1.16.4 \
  /nix/store/nrs8wzd07lvq1m2aji11cx74cnz3c20p-python3.14-macholib-1.16.4-dist \
  /nix/store/95rlb3w74qx9dd6pag1pr4pw935nfa4b-python3.14-pyinstaller-6.15.0 \
  /nix/store/8jak0yi2sivg48vszlk5613hcfr83qm2-python3.14-pyinstaller-6.15.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465091-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1wmfw794cb7m4mr8iazhyrwlqa6w0p5m-python3.13-macholib-1.16.4 \
  /nix/store/243vqq5ggx5x7p9jf23w8vhr5sz6b67d-python3.13-macholib-1.16.4-dist \
  /nix/store/4mzd822i8f1p2ay08igvcw94plgwv4v7-python3.13-pyinstaller-6.15.0 \
  /nix/store/srl6n2wyb8qw016cpnd5rw8hj7snxhhr-python3.13-pyinstaller-6.15.0-dist \
  /nix/store/caxkbsk86lkc8913dkahs6annvx5k9dl-python3.14-macholib-1.16.4 \
  /nix/store/7fyy95rymanwajdjyqnmw2vfgwynl8j2-python3.14-macholib-1.16.4-dist \
  /nix/store/87pi8pfqz43mc4dxzca5p5bzn3j2jri0-python3.14-pyinstaller-6.15.0 \
  /nix/store/ww18ix68fzxq6llmkfy3cxlgpwjwjik2-python3.14-pyinstaller-6.15.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- friture
- friture.dist
- pixelflasher
- pyfa
- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- friture
- friture.dist
- pixelflasher
- pyfa
- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist
