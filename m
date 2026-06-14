From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libknot: 3.5.4 -> 3.5.5
Date: Sun, 14 Jun 2026 08:41:11 +0000
Message-ID: <531583.c4701219759@nixpkgs.nixlore.dev>
In-Reply-To: <531583@nixpkgs.nixlore.dev>
References: <531583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531583#issuecomment-4701219759
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531583`
Commit: [`a79e88fcd77e2433511fe9de0f3a0f02182a0a29`](https://github.com/NixOS/nixpkgs/commit/a79e88fcd77e2433511fe9de0f3a0f02182a0a29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a79e88fcd77e2433511fe9de0f3a0f02182a0a29..pull/531583/head))
Merge: [`b37e85ce70637fff70e76aff69621e26729050ff`](https://github.com/NixOS/nixpkgs/commit/b37e85ce70637fff70e76aff69621e26729050ff)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27493402741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wkbp0b5104anbi3cyykw7wvw8n8nwd9a-python3.13-libknot-3.5.5 \
  /nix/store/s6fb1f5xk08cgmk9rrq0d6sivwkgyjw3-python3.14-libknot-3.5.5-dist \
  /nix/store/xmxahk31scn5cly0h1jbw5ikm33qrrsb-knot-exporter-3.5.5-dist \
  /nix/store/crwlnrqd24j7fgfdms9yfcmxqw29yy3i-knot-exporter-3.5.5 \
  /nix/store/8jgv2w3a7mcwbil0f67v51m2wcrmvj3g-python3.13-libknot-3.5.5-dist \
  /nix/store/ji8lka4fkm1i2xmws3qgydzi5rhghzbm-python3.14-libknot-3.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k50jjypv1ymczbw33hm5pvyxkxvx7yh6-python3.14-libknot-3.5.5 \
  /nix/store/05rqdrpa64a21yphlqj0r82bjlxnyq3v-python3.14-libknot-3.5.5-dist \
  /nix/store/f16akw6yihyg8kasws97kdzzmdnsqkyc-python3.13-libknot-3.5.5 \
  /nix/store/2hr18bivzki4wwrg6q6ycknyp3j8vj0y-knot-exporter-3.5.5 \
  /nix/store/p09k30rrdas4p1i7nyjn0mkjsvldglf0-python3.13-libknot-3.5.5-dist \
  /nix/store/ycw2n0alzbz7m6aanxn9bsn9245fx95v-knot-exporter-3.5.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mp8srv7fpz9yi3fv2jpl4p5l5r0ss7qg-python3.14-libknot-3.5.5 \
  /nix/store/iasmay2d5qnqqj09m513kv12ljg72pgl-knot-exporter-3.5.5-dist \
  /nix/store/2b2xz9qdlbf80wwlz8slq6nkh00z9ffh-python3.13-libknot-3.5.5 \
  /nix/store/myd40fly74d00c5anr5yjhxzfs889hby-python3.14-libknot-3.5.5-dist \
  /nix/store/9mm3g27pnjxxik9jkgbw6pllbxmk3bbn-python3.13-libknot-3.5.5-dist \
  /nix/store/vzpsi1q9ssagwl0ii9cnhl126i54nild-knot-exporter-3.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7xv8izp7si234fcxvs946vxb299m937p-knot-exporter-3.5.5-dist \
  /nix/store/wpkg2nizx1jlx18dyglvv70b77b2yzl8-knot-exporter-3.5.5 \
  /nix/store/kl4kvgsb0bfwkccjkmpgz5xy00aqjcp1-python3.14-libknot-3.5.5-dist \
  /nix/store/fkgsy7dnrfx5lyz9g1c7fraz1kzkcgvn-python3.14-libknot-3.5.5 \
  /nix/store/s50dm41c8gqx1w4jvlfa6n1sjq2wa4jl-python3.13-libknot-3.5.5 \
  /nix/store/y4ii5syzcpbg58985g6434z9bndlfq19-python3.13-libknot-3.5.5-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot
