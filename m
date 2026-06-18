From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strawberry-browser: init at 0.1.11
Date: Thu, 18 Jun 2026 07:40:26 +0000
Message-ID: <532910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532910
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds strawberry-browser, an ai-powered electron browser for macos.

proprietary, shipped as a notarized developer id dmg, so this installs the
prebuilt Strawberry.app into $out/Applications and leaves the bundle untouched
(dontFixup) to keep the signature valid. universal, both darwin arches.

version comes from upstream's version-info json endpoint, not tagged releases,
so updateScript reads it from there.

homepage: https://strawberrybrowser.com/

## Things done
- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] nixpkgs-review: 1 package built (strawberry-browser)
- [x] launches and runs from the store path; gatekeeper accepts (notarized
      developer id), codesign --verify --deep --strict passes
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532910
base-commit: c0a5c08396f9cb337798d63a2fc22a3740575a7a
