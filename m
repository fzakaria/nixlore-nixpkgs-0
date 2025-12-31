From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Wed, 31 Dec 2025 20:13:39 +0000
Message-ID: <475710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475710
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: #265366

Make systemd-provided cryptsetup token modules (TPM2 / FIDO2 / PKCS11) discoverable when invoking `cryptsetup` directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475710
base-commit: c0b0e0fddf73fd517c3471e546c0df87a42d53f4
