From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aeskeyfind: update homepage to archive.org
Date: Wed, 11 Nov 2026 10:26:53 +0000
Message-ID: <586669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586669
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __aeskeyfind__ dead homepage (HTTP 403) to an Internet Archive snapshot, as upstream university site is no longer available.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Checked that `https://web.archive.org/web/20260828170444/https://citp.princeton.edu/our-work/memory/` returns 200 OK.
  - [x] Built locally with `nix-build -A aeskeyfind`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586669
base-commit: 88a489d714f1cec58b4c7e67c98d29435deec0c1
