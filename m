From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mne: 1.11.0 -> 1.12.0
Date: Fri, 24 Apr 2026 22:19:55 +0000
Message-ID: <509150.c4316742561@nixpkgs.nixlore.dev>
In-Reply-To: <509150@nixpkgs.nixlore.dev>
References: <509150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509150#issuecomment-4316742561
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509150`
Commit: [`953f7ca98235b0d971cc903f14b905c286d70239`](https://github.com/NixOS/nixpkgs/commit/953f7ca98235b0d971cc903f14b905c286d70239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/953f7ca98235b0d971cc903f14b905c286d70239..pull/509150/head))
Merge: [`097e8808b10e809376aa8a35853c1bbc39ed965a`](https://github.com/NixOS/nixpkgs/commit/097e8808b10e809376aa8a35853c1bbc39ed965a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24913810260

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509150-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gk422z1bmsyd064hx8r12ysik0w9i84i-python3.13-mne-1.12.0 \
  /nix/store/sd96g6grk96n16mrkchaif69gx2867z3-python3.13-mne-1.12.0-dist \
  /nix/store/zg7dzvxs91xzgjznbvcblgfzjkzmwp3q-python3.14-mne-1.12.0 \
  /nix/store/gqs4hrxgds599phngyqbx70aj0493pki-python3.14-mne-1.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509150-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qz8gylb6rkjiy5n0gz4kp4100ghpvb29-python3.13-mne-1.12.0 \
  /nix/store/v8vqk30ainzqvyfh8xphi909k2qqskzs-python3.13-mne-1.12.0-dist \
  /nix/store/y3wlgzxxi04z4m6mzc7l3ngcly48j8vh-python3.14-mne-1.12.0 \
  /nix/store/dixvx1fwhmii3dwn3w6aisnzs677qcry-python3.14-mne-1.12.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509150-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r8b5i9xw4nsxivl612k37f0bhxnazkdh-python3.13-mne-1.12.0 \
  /nix/store/2x5gh07dj6gkca6cd95wvjaxmvf6yx5n-python3.13-mne-1.12.0-dist \
  /nix/store/hc41bp5hspl2w15xcv767ag1mksjbla2-python3.14-mne-1.12.0 \
  /nix/store/3s9lsw88j53hk2h5qjqk4wz93dbp3f4m-python3.14-mne-1.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509150-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mv4pjwk18yyfmz605xcry6j71s7j3iyk-python3.13-mne-1.12.0 \
  /nix/store/89hlnwmklmkfyyc3nv7vvnjjpaxc53r9-python3.13-mne-1.12.0-dist \
  /nix/store/sda8kfs9hv9xg3xschdp7b736k5pv1ym-python3.14-mne-1.12.0 \
  /nix/store/fs518f8zwfrsjr92hpcrpg6ri5nfk3id-python3.14-mne-1.12.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist
