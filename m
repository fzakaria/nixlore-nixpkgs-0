From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] argocd: 3.5.6 -> 3.6.2
Date: Thu, 19 Nov 2026 09:32:42 +0000
Message-ID: <590301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590301
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __argocd__ from 3.5.6 to 3.6.2.

- Update `ui` `pnpmDeps` hash and Go `vendorHash`.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A argocd` (including `installCheckPhase`).
  - [x] Verified binary with `./result/bin/argocd version --client`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590301
base-commit: a94513cdee868f1398fccc3a6b424857eb44a43f
