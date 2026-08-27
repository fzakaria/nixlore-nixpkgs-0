From: "sharno" <sharno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] handy: 0.9.1 -> 0.9.5
Date: Thu, 27 Aug 2026 04:41:06 +0000
Message-ID: <556912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556912
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cjpais/Handy/compare/v0.9.1...v0.9.5

- Rebased from #550429 which had stuck OfBorg darwin jobs and hash mismatch reports.
- Verified locally on 2026-08-27:
  - x86_64-linux frontendDeps: sha256-bkBgSjXPPLCG2ex67jP/euEX/i4IDaK38g6YkXDDAW0= (built successfully)
  - aarch64-linux frontendDeps: sha256-D2NbqAu3kWWwVlSJ8gjjfU2+Ibej/00D422kVbokeGw= (built via qemu-aarch64 + binfmt, verified)
  - aarch64-darwin: sha256-FTE7l5Cls6Hky49SKFHArPQRlRsEfDhldLP/XqeFTKM= (unverified on Linux, same as #550429)
  - src hash sha256-CYSvo03b7d8CeLtvSdO9cyGSdrlpDupKGHITr7E7LuI= and cargoHash sha256-B9vl5epJc9z0yfTZHknomL5gwp3r33hvDjL2pf1Odpo= verified (vendor built)
- Addresses comment https://github.com/NixOS/nixpkgs/pull/550429#issuecomment-5228265467 where pbsds reported mismatch got sha256-xah6...; with current nixpkgs bun 1.3.13 the D2Nbq hash is correct for aarch64-linux (tested).

Fixes #550429 (parallel green PR).

## Things done
- Built on platform:
  - [x] x86_64-linux (frontendDeps + vendor)
  - [x] aarch64-linux (frontendDeps via qemu)
  - [ ] aarch64-darwin (cannot build on Linux)
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests
- [x] Ran local build for frontendDeps on x86_64 and aarch64
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556912
base-commit: 9e356d7f9c9640aa1900f8f51eedb3737f47b124
