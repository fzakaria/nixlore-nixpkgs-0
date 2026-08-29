From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 21:23:47 +0000
Message-ID: <557780.c5464965499@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#issuecomment-5464965499
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557780`
Commit: [`46f1c4ed4fd480900c9a8f80992a7b503684d7f4`](https://github.com/NixOS/nixpkgs/commit/46f1c4ed4fd480900c9a8f80992a7b503684d7f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46f1c4ed4fd480900c9a8f80992a7b503684d7f4..pull/557780/head))
Merge: [`1ffc61eaaaa2f489ef844556559097ea3331bc37`](https://github.com/NixOS/nixpkgs/commit/1ffc61eaaaa2f489ef844556559097ea3331bc37)

Triggered by @ShowhyT (109768004)
Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33275845428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/mn1ln57g249cz32y8acviv0a3d7yjwik-digilent-waveforms-3.25.1 \
  /nix/store/jqzggvwjsqvypixi2wjrqlni57ai1pbl-digilent-adept-2.30.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/swzpxlxn67908fpl0rwki3glrli53jfz-digilent-waveforms-3.25.1 \
  /nix/store/7wckqh8p3lfpsxqvx7pxd68gsp1saqh5-digilent-adept-2.30.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- digilent-adept
- digilent-waveforms

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- digilent-adept
- digilent-waveforms
