From: "mfukuba" <mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_4_0: 4.0.3 -> 4.0.4
Date: Tue, 12 May 2026 01:11:21 +0000
Message-ID: <519212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519212
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Ruby 4.0 to 4.0.4.

Release notes: https://github.com/ruby/ruby/releases/tag/v4.0.4

This also sets a UTF-8 locale while building Ruby documentation. RDoc may parse referenced source files using the locale encoding; Ruby 4.0.4 includes non-ASCII text in a referenced C source file, which fails under the default US-ASCII locale during documentation generation.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519212
base-commit: 15e3e8263a6293106baaa144e18faf250da820cf
