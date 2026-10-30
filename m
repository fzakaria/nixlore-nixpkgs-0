From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amule: 3.1.0 -> 3.2.0
Date: Fri, 30 Oct 2026 21:26:35 +0000
Message-ID: <581135.c6533806606@nixpkgs.nixlore.dev>
In-Reply-To: <581135@nixpkgs.nixlore.dev>
References: <581135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581135#issuecomment-6533806606
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581135`
Commit: [`e36917d77281800b97a9fb2ece0bfc87da67a165`](https://github.com/NixOS/nixpkgs/commit/e36917d77281800b97a9fb2ece0bfc87da67a165) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e36917d77281800b97a9fb2ece0bfc87da67a165..pull/581135/head))
Merge: [`3d4ac171bb8496eb4d0fe813bb1946addf192270`](https://github.com/NixOS/nixpkgs/commit/3d4ac171bb8496eb4d0fe813bb1946addf192270)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/41128730868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/6hk9b452410jp0q1w1685p5k7n572bqf-amule-3.2.0 \
  /nix/store/s4c8s6nwdgg5hdf8vnv2c8jpwgqs18ar-amule-gui-3.2.0 \
  /nix/store/yg287j5imway7x0y239r8m0mc4nkfdr3-amule-web-3.2.0 \
  /nix/store/2ppbbm7xfgxiy7x1snvpdpxy1iqpy41f-amule-cmd-3.2.0 \
  /nix/store/88gz5l4kr5yc4pn4dn32mi5xf9f9c966-amule-api-3.2.0 \
  /nix/store/1911ryr1bhxc0nr6bibdkm5mirxjymwv-amule-daemon-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/asz5vb41m6bbqv78xqihhkx4viwb3i8k-amule-api-3.2.0 \
  /nix/store/ipr3zcb92gcw2rgxx6bqmmhhqh9jl38g-amule-gui-3.2.0 \
  /nix/store/srjnxv3hcbd2frc640g4gqy6i3x2jjab-amule-daemon-3.2.0 \
  /nix/store/shh5zbbbnd23wgw4pc1lzy7p1bys8q1y-amule-web-3.2.0 \
  /nix/store/mn470mjp5gj7w93vbpvfgznaf3ybcc2f-amule-cmd-3.2.0 \
  /nix/store/c46nc873601xdxg784x31v102hkpzdh7-amule-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ra3lagm70v8a34n38xl4siykn46gjs9m-amule-web-3.2.0 \
  /nix/store/qzm7h35j33l4nc3vkhplw48zmr1p6xpi-amule-cmd-3.2.0 \
  /nix/store/ianplh4597z2dpfxm5bx44qy03l3ilqi-amule-daemon-3.2.0 \
  /nix/store/9n139caagcs902pq00qyjykxs70mnzbl-amule-gui-3.2.0 \
  /nix/store/jmvrmn39zhijzp41c45g9q71yapz569q-amule-api-3.2.0 \
  /nix/store/gsscr1rdnpyy0bh0v23al5j4dayjk68m-amule-3.2.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-cmd
- amule-api

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-api
- amule-cmd

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- amule
- amule-api
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
