From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-vpn: 4.19.1 -> 4.20.0, proton-vpn-cli: 1.1.0 -> 1.1.2
Date: Mon, 30 Nov 2026 12:03:05 +0000
Message-ID: <595520.c7277875179@nixpkgs.nixlore.dev>
In-Reply-To: <595520@nixpkgs.nixlore.dev>
References: <595520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595520#issuecomment-7277875179
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595520`
Commit: [`72c491446e2bc2cc366205a677518b2c1f2ecef8`](https://github.com/NixOS/nixpkgs/commit/72c491446e2bc2cc366205a677518b2c1f2ecef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72c491446e2bc2cc366205a677518b2c1f2ecef8..pull/595520/head))
Merge: [`14cbe14ec433109fe65115c87d883770c75195ba`](https://github.com/NixOS/nixpkgs/commit/14cbe14ec433109fe65115c87d883770c75195ba)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/46412956152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/1ckganfm0104wq30bds9ci8pr62f94ss-python3.13-proton-vpn-api-core-6.2.0 \
  /nix/store/47q65jrmkv8kqmhkflfg35pb9jn486cg-proton-vpn-cli-1.1.2-dist \
  /nix/store/664grdsc2n5fi8v4f4ybpnyhv79j90g4-python3.13-proton-vpn-api-core-6.2.0-dist \
  /nix/store/kza6gaygla4yl1mjq9nw10k35w8wvzpi-python3.14-proton-vpn-daemon-0.14.1-dist \
  /nix/store/bi8xb0wyyfybkbjknm2g4s07h57l0irn-proton-vpn-cli-1.1.2 \
  /nix/store/d63b2xb6l5hbfx38323cgs9353nqdgip-proton-vpn-4.20.0 \
  /nix/store/r77ah31wnhqxiv4j4wkdvqdl7i6c2wrj-python3.14-proton-vpn-daemon-0.14.1 \
  /nix/store/hi6cv87dr2f79krmr3y3ii5s6swj07qc-python3.13-proton-vpn-daemon-0.14.1-dist \
  /nix/store/qrp0lav1zrq7r69nxpzlh5dx15vp0m50-python3.14-proton-vpn-api-core-6.2.0-dist \
  /nix/store/ni1xgci3yrqnayqjfmwalkyfq76h7yps-python3.14-proton-vpn-api-core-6.2.0 \
  /nix/store/immlxx2j2vja6w243cywfqs1d2fc56qc-proton-vpn-4.20.0-dist \
  /nix/store/agpp1h2zcf3cf9h9n6csr7m4fnc8qmyn-python3.13-proton-vpn-daemon-0.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/0224h20bvw7g2swqqfz7w7gdvn6kf360-python3.14-proton-vpn-daemon-0.14.1 \
  /nix/store/m7j1cfabq8b16xksh8vry45d81dsf6a4-python3.13-proton-vpn-api-core-6.2.0 \
  /nix/store/69b4bl6ywy0v3cp52z8z8l1h1xnjxqyb-proton-vpn-cli-1.1.2 \
  /nix/store/chhkwnm89yjdg3v146j3y27n8wkh6vgk-python3.14-proton-vpn-api-core-6.2.0-dist \
  /nix/store/2azqff3lg80kv0m6xn322p2l92qiqnn0-python3.13-proton-vpn-api-core-6.2.0-dist \
  /nix/store/yjjn91ip4nz1m3v801vm7n3pg4wa32h9-python3.13-proton-vpn-daemon-0.14.1 \
  /nix/store/mgkwqxk18a934an50xzskd56i6f872n8-proton-vpn-4.20.0-dist \
  /nix/store/c42qlzy6v0apm2lzqvxj8z55nwd6hnpz-python3.14-proton-vpn-api-core-6.2.0 \
  /nix/store/jn3nrcaap2c4hyr14gr91kr2fw25sk5l-proton-vpn-4.20.0 \
  /nix/store/dqh9q5134b4ibyd9srk6p0zrarkjjsdz-proton-vpn-cli-1.1.2-dist \
  /nix/store/4n277zzmndxags8a0ammb6q7r537izbm-python3.13-proton-vpn-daemon-0.14.1-dist \
  /nix/store/ksg64yalb5lnmbf9xg1khkylh6xlk249-python3.14-proton-vpn-daemon-0.14.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- proton-vpn-cli
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- proton-vpn

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- proton-vpn-cli
- proton-vpn
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
