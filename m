From: "mfukuba" <mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_3_4: 3.4.9 -> 3.4.10
Date: Tue, 30 Jun 2026 13:25:08 +0000
Message-ID: <537061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537061
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Ruby 3.4 to 3.4.10.

Release notes: https://github.com/ruby/ruby/releases/tag/v3_4_10

Targeting staging because ruby_3_4 is the default ruby in nixpkgs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/537061
base-commit: 92ff23e5872b44061dd8f82949bc09ece54a6e97
