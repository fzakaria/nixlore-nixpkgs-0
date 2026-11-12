From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amrnb: fix fetchurl and update homepage
Date: Thu, 12 Nov 2026 11:34:18 +0000
Message-ID: <587146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587146
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __amrnb__ source URL to Internet Archive and homepage to 3GPP (previous domain dead).

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested: 
  - [x] Checked that `https://www.3gpp.org/` returns 200 OK.
  - [x] Verified source tarball downloads from Wayback Machine.
  - [x] Built locally with `NIXPKGS_ALLOW_UNFREE=1 nix-build -A amrnb`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587146
base-commit: ef1a7db9de2a78760dd0ac896be2010083ae50fa
