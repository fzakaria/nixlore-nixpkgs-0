From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.9 -> 6.5.11
Date: Sat, 21 Nov 2026 02:43:13 +0000
Message-ID: <591127.c7056117306@nixpkgs.nixlore.dev>
In-Reply-To: <591127@nixpkgs.nixlore.dev>
References: <591127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591127#issuecomment-7056117306
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 591127`
Commit: [`6d702dd9da9296e9ad4b3745dbf65581d25c96e1`](https://github.com/NixOS/nixpkgs/commit/6d702dd9da9296e9ad4b3745dbf65581d25c96e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d702dd9da9296e9ad4b3745dbf65581d25c96e1..pull/591127/head))
Merge: [`ce75bb7a821fefb9b4d9cb4ecc3f2b89be975f65`](https://github.com/NixOS/nixpkgs/commit/ce75bb7a821fefb9b4d9cb4ecc3f2b89be975f65)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/44855874814/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/g2hvy59wgla2iq1dkjfsa8y1n4k7ir3r-armitage-1.0-unstable-2022-12-05 \
  /nix/store/1gz7mrlzffvclyc5k1xs3ivn3vbrichy-metasploit-framework-6.5.11 \
  /nix/store/jhv7x0gz1z3s4plvkpymp1xq4sw8msaq-msfpc-1.4.5 \
  /nix/store/pxqbsxk652f05bkkpsk9b8qpxy3hpvrr-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/m34895y0i7ybw1z95bf57ykxnnv8qmda-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hirkbfrlk8ganznvbzgj2j9j3h19giik-armitage-1.0-unstable-2022-12-05 \
  /nix/store/8knyx1mbc0z5jc3qxbxrp33jjwizkbxd-social-engineer-toolkit-8.0.3 \
  /nix/store/nlp1913rgdcc96xd9qqvkx0397l567bz-metasploit-framework-6.5.11 \
  /nix/store/zvf31ylnzlxp6v05l61srcxfk1xlr6ii-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/pr9iyck761ghk3id57gyd9flbw4m5w3w-msfpc-1.4.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/91psjzmsg07x3i10jk7h7qy8ljblxyfj-metasploit-framework-6.5.11 \
  /nix/store/23qlycpnbpnf65fg2g40b2gy3rya8b33-armitage-1.0-unstable-2022-12-05 \
  /nix/store/nqgrgj8c68wmgyc7f5v2n66hip9nym2w-msfpc-1.4.5 \
  /nix/store/8dkvhqxphahqhddyivy9q1qvplc657ja-social-engineer-toolkit-8.0.3 \
  /nix/store/sxc288dfkk447pcy2i63sbjizyrdhygb-nmapautomator-0-unstable-2021-04-10
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- metasploit
- msfpc
- nmapautomator
- armitage
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- nmapautomator
- social-engineer-toolkit
