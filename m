From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] auto-editor: 31.7.2 -> 31.9.0
Date: Mon, 16 Nov 2026 16:02:12 +0000
Message-ID: <589076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589076
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __auto-editor__ from 31.7.2 to 31.9.0.

- Add `libass` (along with `harfbuzz`, `fribidi`, `freetype`, and `libunibreak` required during linking) to `buildInputs`.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A auto-editor`.
  - [x] Verified binary with `./result/bin/auto-editor --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589076
base-commit: 1243de60c8c2ddccdf6c7b9ec21af994d996465c
