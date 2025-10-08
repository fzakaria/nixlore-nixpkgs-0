From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Wed, 08 Oct 2025 03:29:48 +0000
Message-ID: <442965.c3379440246@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#issuecomment-3379440246
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442965 --package clickhouse-backup --package pkgsMusl.syncthing --package pkgsCross.aarch64-multiplatform.syncthing --package pkgsCross.aarch64-multiplatform.go --package pkgsCross.ppc64-elfv1.buildPackages.go --package pkgsStatic.syncthing --package pkgsCross.aarch64-multiplatform.clickhouse-backup --package go --package pkgsMusl.go --package nixosTests.traefik --package pkgsStatic.clickhouse-backup --package pkgsMusl.clickhouse-backup --package pkgsCross.ppc64-elfv1.clickhouse-backup --package go.passthru.tests.clickhouse-backup-is-pie --package tailscale --package syncthing --package pkgsStatic.go`
Commit: `dbb57d8d86f6fcc92d28c3d6835a83d85bb5e4b5`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.traefik

  :white_check_mark: 17 packages built:

- clickhouse-backup
- go
- go.passthru.tests.clickhouse-backup-is-pie
- pkgsCross.aarch64-multiplatform.clickhouse-backup
- pkgsCross.aarch64-multiplatform.go
- pkgsCross.aarch64-multiplatform.syncthing
- pkgsCross.ppc64-elfv1.buildPackages.go
- pkgsCross.ppc64-elfv1.clickhouse-backup
- pkgsMusl.clickhouse-backup
- pkgsMusl.go
- pkgsMusl.syncthing
- pkgsStatic.clickhouse-backup
- pkgsStatic.go
- pkgsStatic.syncthing
- syncthing
- tailscale
- tailscale.derper (tailscale.derper.derper)

---
```
RELRO           Stack Canary      NX            PIE             RPATH      RUNPATH      Symbols         FORTIFY    Fortified   Fortifiable      Name                            
Partial RELRO   No Canary Found   NX enabled    PIE Enabled     No RPATH   No RUNPATH   No Symbols      N/A         0           0                /nix/store/7ay341b3s8v9x3m16hk2mhdf5xyrfjhk-tailscale-1.88.3/bin/.tailscaled-wrapped  
Partial RELRO   No Canary Found   NX enabled    PIE Enabled     No RPATH   No RUNPATH   95295 symbols   N/A         0           0                /nix/store/iz85v9zsmhy78lxjgpm1h6lr5wcri573-clickhouse-backup-2.6.39/bin/clickhouse-backup
Full RELRO      Canary Found      NX enabled    PIE Enabled     No RPATH   RUNPATH      38924 symbols   Yes        4           7                /nix/store/py71p4cdcg9qvvsavjhshr746j783q2c-syncthing-aarch64-unknown-linux-gnu-2.0.8/bin/syncthing
```
