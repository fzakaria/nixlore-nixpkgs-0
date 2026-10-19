From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.blackfire: add PHP 8.6 support
Date: Mon, 19 Oct 2026 07:49:24 +0000
Message-ID: <575870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575870
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #575104: blackfire-php 2026.10.2 ships PHP 8.6 builds (https://docs.blackfire.io/changelogs/php-probe.md), but the update script only refreshes existing hashes.

Tested on x86_64-linux: `php86Extensions.blackfire` builds and loads in php86 (`php --ri blackfire` → `2026.10.2~linux-x64-non_zts86`).

Related with https://github.com/NixOS/nixpkgs/pull/574376

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575870
base-commit: 467a48255a2516f275237a7bb87dcce39000206d
