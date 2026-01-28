From: "pilif" <pilif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php8*Extensions.imagick: 3.8.0 -> 3.8.1
Date: Wed, 28 Jan 2026 12:05:11 +0000
Message-ID: <484709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484709
X-GitHub-Login: pilif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://pecl.php.net/package-changelog.php?package=imagick&release=3.8.1

main motivation for the PR is that 8.3.1 fixes building with PHP-8.5 which was just merged (#481104)

## Things done

- Built on platform:
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484709
base-commit: ab2f9de9346e514042c52e0a896464d02868b34c
