From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Sat, 17 Oct 2026 11:53:47 +0000
Message-ID: <555789.c6233571578@nixpkgs.nixlore.dev>
In-Reply-To: <555789@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789#issuecomment-6233571578
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 555789`
Commit: [`d67c6f2090750e686c66054cd74960d1de935561`](https://github.com/NixOS/nixpkgs/commit/d67c6f2090750e686c66054cd74960d1de935561) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d67c6f2090750e686c66054cd74960d1de935561..pull/555789/head))
Merge: [`f9eb24659bfafac3f4e995f6e99d92f2dc56f0c7`](https://github.com/NixOS/nixpkgs/commit/f9eb24659bfafac3f4e995f6e99d92f2dc56f0c7)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/39029707998/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/p53rkrgvgba48axz02z3a2h427g0znws-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/dprbxpawjcf1drbpaxayfzk35sz3928b-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/dwjrx9y046s01w44d094fc0dpfrqkyp6-python3.13-apprise-1.13.0 \
  /nix/store/r5f52rz724zxxn12166m76g135k27snq-pinchflat-2025.9.26 \
  /nix/store/ayd9ywjffy2h08rp6wn3m2ds4w7yry2s-python3.13-pync-2.0.3 \
  /nix/store/ql0jx6d6rlga0m9fmjnqcmc44fa6fdbc-terminal-notifier-3.1.0 \
  /nix/store/pbdcrp1s2wq2q4691cazs0awrx4k4njb-profanity-0.18.2 \
  /nix/store/dsc5hq8nmf213kxhaar517y22hn3zvm2-nixpkgs-manual-26.11 \
  /nix/store/f7qfyw23y16nnqd5j25lra15md7zd28l-python3.14-apprise-1.13.0-dist \
  /nix/store/j02rmwvp95whr60cvh1xxjfyaz3vjx73-python3.14-apprise-1.13.0 \
  /nix/store/r4nqjkjwjhk503v6d9bz2m129jxfi9hn-shelfmark-1.4.0 \
  /nix/store/6rpq8wklw9ifksjfgj93gym0dxn0lchy-python3.14-apprise-1.13.0 \
  /nix/store/28sh3hw8i30wy53jkx526ik2mmpnx5l0-nemorosa-0.5.0-dist \
  /nix/store/6z6h8fgx0kzj86gih5wyq1q5qzal48xw-python3.13-apprise-1.13.0-dist \
  /nix/store/9argmdjxw360my9vrhd7ids1adgsmrqg-changedetection-io-0.53.6 \
  /nix/store/cdsnw65av9z167qx6alyabik38mpwaql-python3.14-pync-2.0.3 \
  /nix/store/hbxmk8p9np9c246sciqgrssbn1l75zs3-python3.14-apprise-1.13.0-dist \
  /nix/store/lhvf952xdm042irs1cvdkr726kpc1ik4-python3.14-pync-2.0.3-dist \
  /nix/store/95lnn48nlhbza8m9rgsmh4chrjq724n2-changedetection-io-0.53.6-dist \
  /nix/store/hn7bj0a5ck0ad54srq66nx5g9gryczgd-python3.13-pync-2.0.3-dist \
  /nix/store/0x1nwymk14zx2fy62x1s989wyqfg8n5p-moonraker-0.10.0 \
  /nix/store/f0aclw7jrrzqa4z5ganskwy6r832q874-healthchecks-4.4 \
  /nix/store/hwkp1al5wwsxyfv3qwnz1bpa02crkyd0-nemorosa-0.5.0
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- borgmatic
- mealie
- prefect
- prometheus-borgmatic-exporter
- python313Packages.prefect
- python314Packages.prefect
- unifi-protect-backup

  :white_check_mark: 14 packages built:

- apprise
- changedetection-io
- healthchecks
- moonraker
- nemorosa
- nixpkgs-manual
- pinchflat
- profanity
- python313Packages.apprise
- python313Packages.pync
- python314Packages.apprise
- python314Packages.pync
- shelfmark
- terminal-notifier
