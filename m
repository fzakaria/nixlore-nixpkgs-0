From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gaphor: 3.3.2 -> 3.4.0
Date: Fri, 27 Nov 2026 08:56:02 +0000
Message-ID: <594023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594023
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __gaphor__ from 3.3.2 to 3.4.0.

- Add `"pycairo"` to `pythonRelaxDeps` (`3.4.0` specifies `>=1.29.2`, nixpkgs currently has `1.29.0`).

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A gaphor`.
  - [x] Verified binary with `./result/bin/gaphor --help`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594023
base-commit: 8d150a75d715d37a6a1872da4dd4a50f9d01b459
