From: "stamnostomp" <stamnostomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proton-vpn: update to latest versions
Date: Wed, 09 Sep 2026 19:33:11 +0000
Message-ID: <561708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561708
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update the ProtonVPN Linux packages to their latest upstream releases:

- `proton-vpn`: 4.16.5 -> 4.18.1
- `python3Packages.proton-core`: 0.7.0 -> 0.7.4
- `python3Packages.proton-vpn-api-core`: 5.2.5 -> 5.5.11
- `python3Packages.proton-vpn-daemon`: 0.13.6 -> 0.13.8

### Build fixes included

- `proton-vpn`: add `gettext` to `nativeBuildInputs` so the application's `.po` translation files compile
- `proton-vpn`: drop the now-unused `proton-vpn-local-agent` dependency
- `proton-vpn`: disable `tests/unit/demo` which segfaults when creating GTK demo screens in headless builds
- `proton-vpn-api-core`: disable tests requiring the Rust extension `proton.vpn.platform`, which upstream's Python build does not produce

## Things done

- Built on platform(s): linux x86_64 (tested locally)
- Tested execution of all binary files
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561708
base-commit: 891b39ed95bd04ada30c33e192a5ad7e2b0a870b
