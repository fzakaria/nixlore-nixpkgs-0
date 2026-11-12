From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amd-libflame: update homepage
Date: Thu, 12 Nov 2026 11:07:45 +0000
Message-ID: <587131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587131
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __amd-libflame__ dead homepage to official AMD AOCL portal (upstream rebranded libflame to AOCL-LAPACK).

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Checked that `https://www.amd.com/en/developer/aocl.html` returns 200 OK.
  - [x] Built locally with `nix-build -A amd-libflame`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587131
base-commit: cea8a30082e00df04dc9c2fd0d93f35748a72bb4
