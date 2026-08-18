From: "benthecarman" <benthecarman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lndinit: 0.1.22-beta -> 0.1.36-beta
Date: Tue, 18 Aug 2026 20:32:34 +0000
Message-ID: <554054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554054
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates lndinit to 0.1.36-beta.

Release notes: https://github.com/lightninglabs/lndinit/releases/tag/v0.1.36-beta

Verification on x86_64-linux:
- `nix-build -A lndinit --no-out-link`
- Go package checks passed
- startup banner reports version 0.1.36-beta

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554054
base-commit: e2696ae5f1fa317765a1836eef8d73da0acbdd26
