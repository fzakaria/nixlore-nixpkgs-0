From: "srinitude" <srinitude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webular: init at 0.3.2
Date: Wed, 28 Oct 2026 22:55:19 +0000
Message-ID: <580276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580276
X-GitHub-Login: srinitude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds webular, a universal web research CLI (https://github.com/srinitude/webular, Apache-2.0), and adds its author as maintainer.

The package installs the release's prebuilt executable (a Bun single-file build), so it sets sourceProvenance to binaryNativeCode and dontStrip (stripping drops the embedded payload). Hashes match the release's SHA256SUMS: https://github.com/srinitude/webular/releases/tag/v0.3.2

## Things done
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Follows the [by-name](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) layout.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Not built locally yet; relying on CI for the first build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580276
base-commit: 17536c99a8d190b016771578819ad71b124c1799
