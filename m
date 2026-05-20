From: "mfukuba" <mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_4_0: 4.0.4 -> 4.0.5
Date: Wed, 20 May 2026 01:33:10 +0000
Message-ID: <522117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522117
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Ruby 4.0 to 4.0.5.

Release notes: https://github.com/ruby/ruby/releases/tag/v4.0.5

This release includes a fix for CVE-2026-46727:
https://www.ruby-lang.org/en/news/2026/05/20/getaddrinfo-cve-2026-46727/

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests
  - [ ] lib/tests
- [ ] Ran `nixpkgs-review`
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md and relevant READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522117
base-commit: 06ec919c834ba8dfc1c4c1d7961dec3a4a6be977
