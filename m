From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-securitycenter: 1.44.0 -> 1.45.0
Date: Mon, 08 Jun 2026 05:15:20 +0000
Message-ID: <529387.c4645667167@nixpkgs.nixlore.dev>
In-Reply-To: <529387@nixpkgs.nixlore.dev>
References: <529387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529387#issuecomment-4645667167
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529387`
Commit: [`a108f9fa6fe5f65dd1ed06c36e1ee407dfb081c8`](https://github.com/NixOS/nixpkgs/commit/a108f9fa6fe5f65dd1ed06c36e1ee407dfb081c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a108f9fa6fe5f65dd1ed06c36e1ee407dfb081c8..pull/529387/head))
Merge: [`5a5a24592ed4828f4826ed12739a7db2df0b1458`](https://github.com/NixOS/nixpkgs/commit/5a5a24592ed4828f4826ed12739a7db2df0b1458)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27117203639

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529387-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fqpwk39n6iry5286h9nvm9xqiiympk7n-python3.13-google-cloud-securitycenter-1.45.0 \
  /nix/store/awy3glji9snym4an5klqnh3mgjxj9jbn-python3.13-google-cloud-securitycenter-1.45.0-dist \
  /nix/store/x62z6vq6x1bhmhjkfjbc2gac7yrvznbl-python3.14-google-cloud-securitycenter-1.45.0 \
  /nix/store/3mydr7kqb2yf4ad1zkmzzs6pms0dxw3i-python3.14-google-cloud-securitycenter-1.45.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529387-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xm1d06fyv85vkcbcyq02ik4p57kf1q12-python3.13-google-cloud-securitycenter-1.45.0 \
  /nix/store/2z2i0fh12skxldcyzh3fa34miva0cf4c-python3.13-google-cloud-securitycenter-1.45.0-dist \
  /nix/store/wwiivynmn0gl6qi2rpygx3a5432j40aq-python3.14-google-cloud-securitycenter-1.45.0 \
  /nix/store/34ik05a7r07xid6zphcai4hgz1vdqm4q-python3.14-google-cloud-securitycenter-1.45.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529387-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/skhdl5wla45r8dxh4qj9q4j3nz6kmxm4-python3.13-google-cloud-securitycenter-1.45.0 \
  /nix/store/q9km61qbsn6h80r95smm0v3vxqjikm1p-python3.13-google-cloud-securitycenter-1.45.0-dist \
  /nix/store/129w9kqxqy10hyaxdzqsh5gif7fzp496-python3.14-google-cloud-securitycenter-1.45.0 \
  /nix/store/mibwa0li0b65cz61w76a0s6rdjrxm2kb-python3.14-google-cloud-securitycenter-1.45.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529387-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pwdjsmiv513ga74k7ca9hazyrd83jjqn-python3.13-google-cloud-securitycenter-1.45.0 \
  /nix/store/sv0vj9h9k5wfx3vmpwr1vj41dagza5hg-python3.13-google-cloud-securitycenter-1.45.0-dist \
  /nix/store/mwq214lvb7lfmd91k5b3fnm8v0snii25-python3.14-google-cloud-securitycenter-1.45.0 \
  /nix/store/27xkx7cyjh4vphpa5dipbj36g962q5k6-python3.14-google-cloud-securitycenter-1.45.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-securitycenter
- python314Packages.google-cloud-securitycenter

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-securitycenter
- python314Packages.google-cloud-securitycenter

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-securitycenter
- python314Packages.google-cloud-securitycenter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-securitycenter
- python314Packages.google-cloud-securitycenter
