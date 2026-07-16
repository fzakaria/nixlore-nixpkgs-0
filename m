From: "mothzarella" <mothzarella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vesktop: migrate from electron_40 to electron_42
Date: Thu, 16 Jul 2026 10:39:09 +0000
Message-ID: <542528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542528
X-GitHub-Login: mothzarella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron_40 is EOL and marked insecure. Use electron_42 instead.

Once #537831 (electron_43) is merged, vesktop should be migrated to electron_43.

Resolves: #542512

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran `nixpkgs-review`
- [ ] Tested basic functionality of all binary files
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update
- [x] Fits CONTRIBUTING.md
- [x] Follows the automation/AI policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542528
base-commit: d97f35d9a4ec8ba8e981698410c8b2266e530371
