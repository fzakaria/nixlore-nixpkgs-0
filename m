From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFlutterApplication equivilent that works like buildNpmPackage
Date: Tue, 22 Jul 2025 04:49:31 +0000
Message-ID: <427325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427325
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current buildFlutterApplication uses [pub2nix](https://github.com/paulyoung/pub2nix) to add hashes to the lock files however [hashes are now included](https://github.com/dart-lang/pub/issues/2462) in the pubspec.lock file. If you didnt have to add an extra preprocessing step it would make packaging flutter applications easier.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427325
