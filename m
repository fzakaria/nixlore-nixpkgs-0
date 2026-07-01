From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-netapp: 0.10.0 -> 0.10.1
Date: Wed, 01 Jul 2026 12:29:13 +0000
Message-ID: <537390.c4854798837@nixpkgs.nixlore.dev>
In-Reply-To: <537390@nixpkgs.nixlore.dev>
References: <537390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537390#issuecomment-4854798837
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537390`
Commit: [`a5a9297b660d08a7f2010688e14f501e1d9c5621`](https://github.com/NixOS/nixpkgs/commit/a5a9297b660d08a7f2010688e14f501e1d9c5621) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5a9297b660d08a7f2010688e14f501e1d9c5621..pull/537390/head))
Merge: [`66f16bbf0f7b261dabf2de83dbe5788fea042b0b`](https://github.com/NixOS/nixpkgs/commit/66f16bbf0f7b261dabf2de83dbe5788fea042b0b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28517038655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1vnqw5f0gqrh0ip93gb1ks15l1vav1h2-python3.13-google-cloud-netapp-0.10.1 \
  /nix/store/iz5nvcm7m8dv1q0g6xs5cdfhy4w0ss8s-python3.14-google-cloud-netapp-0.10.1 \
  /nix/store/hh0cibkhazdcvkd1ki2adk62sch2pjjd-python3.13-google-cloud-netapp-0.10.1-dist \
  /nix/store/382rgj4z1ypk4d268vdisv5z9lfgy2x2-python3.14-google-cloud-netapp-0.10.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xc117bsw53wlvrvc5lhw7vws70ffx406-python3.13-google-cloud-netapp-0.10.1-dist \
  /nix/store/9rrw8fy0j0zarc66lxpkd2h330jfskd7-python3.13-google-cloud-netapp-0.10.1 \
  /nix/store/x3ynd4xdxwjpavzx9m6rs10blz8r8qs3-python3.14-google-cloud-netapp-0.10.1-dist \
  /nix/store/w1sm86gksygywlcaffdbmqzh0g7bmfpv-python3.14-google-cloud-netapp-0.10.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4mblk2j4qb4zbn68bm3f154dp3skhx2q-python3.13-google-cloud-netapp-0.10.1 \
  /nix/store/hsxbivhg3llzx0m0l1ibvp7w801adnl4-python3.14-google-cloud-netapp-0.10.1 \
  /nix/store/b601i5iwf3mpxl17wfm2q4r6hgm0w1zq-python3.14-google-cloud-netapp-0.10.1-dist \
  /nix/store/l0v5zay7gwb40yp6n16apb0i9xhfdg5j-python3.13-google-cloud-netapp-0.10.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5kkck85p070a4pda0mv41gc9xxbmx02v-python3.13-google-cloud-netapp-0.10.1-dist \
  /nix/store/blb4c5l7x9ngmcv2ih61h9qnmlrwf7di-python3.13-google-cloud-netapp-0.10.1 \
  /nix/store/hyqz21gw9li8hq9w4xp2l9yw310xkkfl-python3.14-google-cloud-netapp-0.10.1-dist \
  /nix/store/nhnp9ajyzs901g3mm286zrnsf71cwrsn-python3.14-google-cloud-netapp-0.10.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.google-cloud-netapp
- python314Packages.google-cloud-netapp

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.google-cloud-netapp
- python314Packages.google-cloud-netapp

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.google-cloud-netapp
- python314Packages.google-cloud-netapp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.google-cloud-netapp
- python314Packages.google-cloud-netapp
