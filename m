From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textacy: fix build
Date: Tue, 14 Jul 2026 15:36:17 +0000
Message-ID: <541837.c4971024398@nixpkgs.nixlore.dev>
In-Reply-To: <541837@nixpkgs.nixlore.dev>
References: <541837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541837#issuecomment-4971024398
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541837`
Commit: [`68dd877e3d3f28ab211d1d10beec3df5a813e386`](https://github.com/NixOS/nixpkgs/commit/68dd877e3d3f28ab211d1d10beec3df5a813e386) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68dd877e3d3f28ab211d1d10beec3df5a813e386..pull/541837/head))
Merge: [`e856fdac337137785c62630c4afd4cc6cc876452`](https://github.com/NixOS/nixpkgs/commit/e856fdac337137785c62630c4afd4cc6cc876452)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29345663535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/aglaymzfc7xmnap7p0kqmw9hdfbxzjgq-python3.13-textacy-0.13.0-dist \
  /nix/store/bn869h9d7wml4vbzacl6asb3qs49y8a8-python3.14-textacy-0.13.0 \
  /nix/store/dgjk87ka455dfpw7igasq6c7zadmfqb1-python3.13-textacy-0.13.0 \
  /nix/store/xrbma8ny8d28yajvv62hdnbf2ak7f56w-python3.14-textacy-0.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2zdixg4hmyzm8gzfjdx6g4d05z8883nl-python3.14-textacy-0.13.0-dist \
  /nix/store/ng1ycq9ccdqddjmx1179skszgf5a2a82-python3.14-textacy-0.13.0 \
  /nix/store/gqx8fgi442bzs94vl1ml0zwaaskbij4q-python3.13-textacy-0.13.0 \
  /nix/store/mfkajvzv5qwgcj6s0g0jwli4ck8v7857-python3.13-textacy-0.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bhi7n2s5lzy7lrppklk263bxy5w8ni62-python3.14-textacy-0.13.0-dist \
  /nix/store/jz66g779fv6jr2r3dswgn0pwlasnj1b9-python3.13-textacy-0.13.0 \
  /nix/store/ibdgd72k1wwcfldjs8bfcasi234l5xar-python3.13-textacy-0.13.0-dist \
  /nix/store/4qrkysi790pm3786xlvi5vdh39kdifas-python3.14-textacy-0.13.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.textacy
- python314Packages.textacy

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.textacy
- python314Packages.textacy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.textacy
- python314Packages.textacy
