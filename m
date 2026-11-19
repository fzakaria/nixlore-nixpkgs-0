From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acr-cli: 0.19 -> 0.21
Date: Thu, 19 Nov 2026 09:10:41 +0000
Message-ID: <590289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590289
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __acr-cli__ from 0.19 to 0.21.

- Skip `TestPurgeDanglingManifestsWithAgoAndKeep` in `checkFlags` because its hardcoded `2026-01-15` timestamp is now older than 300 days.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Ran unit tests (`checkPhase` passed with `TestPurgeDanglingManifestsWithAgoAndKeep` skipped).
  - [x] Built locally with `nix-build -A acr-cli`.
  - [x] Verified binary with `./result/bin/acr version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590289
base-commit: 60ae43c36278b938024b2c51c6da0beaea6ea84e
