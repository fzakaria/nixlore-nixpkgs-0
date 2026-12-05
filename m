From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] rage: 0.12.1 -> 0.13.0
Date: Sat, 05 Dec 2026 14:48:09 +0000
Message-ID: <597950.c7439877975@nixpkgs.nixlore.dev>
In-Reply-To: <597950@nixpkgs.nixlore.dev>
References: <597950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597950#issuecomment-7439877975
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597950 --tests`
Commit: [`678ff2615ccc0895b07f6a234fe76f389ac93914`](https://github.com/NixOS/nixpkgs/commit/678ff2615ccc0895b07f6a234fe76f389ac93914) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/678ff2615ccc0895b07f6a234fe76f389ac93914..pull/597950/head))
Merge: [`e1a175bd5a0538d12368a0f463fa2f8eb6d5546d`](https://github.com/NixOS/nixpkgs/commit/e1a175bd5a0538d12368a0f463fa2f8eb6d5546d)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47531476051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6wlfmxkvp3r1xhknjzaj5p1m1xhgrylc-age-plugin-ledger-0.1.2 \
  /nix/store/7lr8y9pq57wmc7zc6zw47bl7wkb2p1w8-rage-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/n5sxkfvmz1534sl678p0y81bgn1z02a2-rage-0.13.0 \
  /nix/store/af8y5bhg7m5csnw2837bbr0551wv50qx-age-plugin-ledger-0.1.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- rage
- age-plugin-ledger

---
### `aarch64-linux`
:x: 2 packages failed to build:

- rage
- age-plugin-ledger

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- age-plugin-ledger
- rage
