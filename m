From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotnetCorePackages.sdk_10_0: 10.0.401 -> 10.0.402
Date: Thu, 15 Oct 2026 07:52:07 +0000
Message-ID: <574336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574336
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump dotnet 10.0 VMR-bootstrap SDK (10.0.112 -> 10.0.113) and prebuilt binary SDK band (10.0.401 -> 10.0.402) together; both share runtime 10.0.12 -> 10.0.13.
- These must land in a single commit: `combineSdk` in `pkgs/development/compilers/dotnet/source/default.nix` requires the two bands to have matching runtime versions.

## Test plan
- [ ] `nix build .#dotnetCorePackages.sdk_10_0`
- [ ] `nix-instantiate --eval -E 'with import ./. {}; dotnetCorePackages.dotnet_10.sdk.version'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574336
base-commit: 9eff724fc2b72ee1e4d8d074307c4b09dcfef7dd
