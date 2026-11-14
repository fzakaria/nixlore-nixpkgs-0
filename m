From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atasm: 1.29 -> 1.32
Date: Sat, 14 Nov 2026 10:58:17 +0000
Message-ID: <588077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588077
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __atasm__ from 1.29 to 1.32.

- Remove obsolete `0000-file-not-found.diff` as upstream fixed the `atasm.txt` path in the Makefile.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Built locally with `nix-build -A atasm`.
  - [x] Verified binary execution with `./result/bin/atasm -v`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588077
base-commit: 0fdf255d0cc8ebd1ccbee6bcab00fd304d8b3825
