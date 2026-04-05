From: "14NGiestas" <14NGiestas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fortran-fpm: 0.11.0 -> 0.13.0
Date: Sun, 05 Apr 2026 00:54:26 +0000
Message-ID: <506818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506818
X-GitHub-Login: 14NGiestas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package update

Bump `fortran-fpm` from 0.11.0 to 0.13.0.

Resolves #506814

## Changelog

- [v0.12.0](https://github.com/fortran-lang/fpm/releases/tag/v0.12.0)
- [v0.13.0](https://github.com/fortran-lang/fpm/releases/tag/v0.13.0) (latest, 2026-02-17)

### Highlights
- Custom module install directory
- Custom build folder
- Features and profiles support
- Multiple simultaneous library targets
- flang-new first-class support
- AMD flang compiler support
- macOS ARM64 and Intel x86_64 release artifacts
- Numerous bug fixes

## Things done
- Built on platform: x86_64-linux (hash verified)
- Source: single-file Fortran 90 bootstrap (`fpm-0.13.0.F90`)
- Hash computed via `nix hash path --type sha256`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506818
base-commit: f97e195236002ce34b91d43ffe68557ac7d007fc
