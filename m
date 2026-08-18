From: "benthecarman" <benthecarman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightning-terminal: 0.17.0-alpha -> 0.17.2-alpha
Date: Tue, 18 Aug 2026 20:31:12 +0000
Message-ID: <554052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554052
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Lightning Terminal to 0.17.2-alpha.

Release notes: https://github.com/lightninglabs/lightning-terminal/releases/tag/v0.17.2-alpha

Verification on x86_64-linux:
- `nix-build -A lightning-terminal --no-out-link`
- Go package checks passed
- frontend UI build passed
- install-time version check passed
- `nix-build -A lightning-terminal.tests.litd-app --no-out-link` passed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554052
base-commit: 2f29f8094e7b9852d12f421c68b02cac6d87fcb5
