From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2026-06-09 -> 2026-07-07
Date: Tue, 07 Jul 2026 08:34:06 +0000
Message-ID: <539192.c4901764616@nixpkgs.nixlore.dev>
In-Reply-To: <539192@nixpkgs.nixlore.dev>
References: <539192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539192#issuecomment-4901764616
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539192`
Commit: [`b84601f8136f8ebe7c765868136af01a2f9ec52d`](https://github.com/NixOS/nixpkgs/commit/b84601f8136f8ebe7c765868136af01a2f9ec52d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b84601f8136f8ebe7c765868136af01a2f9ec52d..pull/539192/head))
Merge: [`8310f1b8e31eb09a67390d9ed8bb69205964509f`](https://github.com/NixOS/nixpkgs/commit/8310f1b8e31eb09a67390d9ed8bb69205964509f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28852483939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m7zkg2d3k9zraj8nd4rp2l94cva1b9dj-exploitdb-2026-07-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qqz18rjish2cxmcglv97i6qvgba7ba04-exploitdb-2026-07-07
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/idzkfv3wyca28zfil8if5ryi392xg33w-exploitdb-2026-07-07
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- exploitdb
