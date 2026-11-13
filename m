From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atac: 0.23.1 -> 0.24.0
Date: Fri, 13 Nov 2026 16:30:06 +0000
Message-ID: <587754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587754
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __atac__ from 0.23.1 to 0.24.0.

- Skip two MQTT TLS tests that require platform certificates / network unavailable in the sandbox.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Ran unit tests (35 passed, 2 tests skipped).
  - [x] Built locally with `nix-build -A atac`.
  - [x] Verified binary with `./result/bin/atac --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587754
base-commit: f6940e019ac3f780c9120cd29cfcbc96de624d85
