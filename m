From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anybadge: 1.16.0 -> 1.18.0
Date: Sat, 14 Nov 2026 10:38:40 +0000
Message-ID: <588062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588062
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __anybadge__ from 1.16.0 to 1.18.0.

- Switch build-system to `setuptools-scm` as upstream migrated to `pyproject.toml`.
- Remove obsolete `postPatch` (setup.py was removed upstream).

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Ran test suite with `pytestCheckHook`.
  - [x] Built locally with `nix-build -A anybadge`.
  - [x] Verified CLI works with `./result/bin/anybadge --help`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588062
base-commit: 8a78428d65f174212fe34d673f78bd0a9097bdd5
