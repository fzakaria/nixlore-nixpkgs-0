From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] rage: 0.12.1 -> 0.13.0
Date: Sat, 05 Dec 2026 17:19:58 +0000
Message-ID: <597950.c7442057851@nixpkgs.nixlore.dev>
In-Reply-To: <597950@nixpkgs.nixlore.dev>
References: <597950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597950#issuecomment-7442057851
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597950 --tests`
Commit: [`87abd7b97955500de9ce6c0580f0b103808cbf71`](https://github.com/NixOS/nixpkgs/commit/87abd7b97955500de9ce6c0580f0b103808cbf71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87abd7b97955500de9ce6c0580f0b103808cbf71..pull/597950/head))
Merge: [`31e4de273a1701c188c6e228ced9096cdbcfc70d`](https://github.com/NixOS/nixpkgs/commit/31e4de273a1701c188c6e228ced9096cdbcfc70d)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47546133117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/d1vpdgfrn6mrvy86rn1n7fnjfzjy2dgq-age-plugin-ledger-0.1.2 \
  /nix/store/ydgr7dwckrfg2rdd7wfqvcpxq3hph9l8-rage-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/nmc3lcn8jc4ybb2rzd78wmc7xb648kjy-age-plugin-ledger-0.1.2 \
  /nix/store/py26dcbli8bv8r4vznf78g0jaacdrync-rage-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/zzrnxj2i4jwjj3y70czrzkc7qlfqrsx4-rage-0.13.0 \
  /nix/store/7hd8y90w7ma0la60r0wbpipv6cad4q5d-age-plugin-ledger-0.1.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- rage
- age-plugin-ledger

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- rage
- age-plugin-ledger

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- age-plugin-ledger
- rage
