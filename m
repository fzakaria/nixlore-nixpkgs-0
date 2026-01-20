From: "tartavull" <tartavull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 10:46:53 +0000
Message-ID: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- fix Django sqlite/perf test issues on darwin and tidy test settings
- avoid jaraco-test doctest crash on darwin
- relax orjson memory leak threshold on darwin
- handle pyarrow timezone-absent tests on darwin
- fix pytest-doctestplus ufunc lineno handling
- adjust simple-parsing darwin test deps

## Testing
- nix build .#python311Packages.django
- nix build .#python311Packages.jaraco-test
- nix build .#python311Packages.orjson
- nix build .#python311Packages.pyarrow
- nix build .#python311Packages.pytest-doctestplus
- nix build .#python311Packages.simple-parsing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481916
base-commit: b6cb9a314905098b25f38c8fbc6c3712d7c59b18
