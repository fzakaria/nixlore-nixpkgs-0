From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flyctl: 0.5.5 -> 0.5.19
Date: Fri, 27 Nov 2026 09:25:11 +0000
Message-ID: <594036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594036
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __flyctl__ from 0.5.5 to 0.5.19.

- Skip `TestSetupGitHubActionsToken` which fails in the sandbox environment.
- 
### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A flyctl`.
  - [x] Verified binary with `./result/bin/flyctl version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594036
base-commit: 176f744b692ac142f30c836070ef17639875a7d2
