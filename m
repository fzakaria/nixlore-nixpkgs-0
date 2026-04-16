From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] treewide: remove executable bit from .nix files
Date: Thu, 16 Apr 2026 22:14:32 +0000
Message-ID: <510723.patch.f29ef850eee3@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/f29ef850eee30b59feccc1e7bf86c44d63311df0
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files have the executable bit set but no shebang line,
which will be flagged by nixpkgs-vet NPV-145.

(cherry picked from commit 96ab990e911baaf97808109f45d4cce435d765d6)
---
 nixos/modules/services/networking/speedify.nix | 0
 pkgs/by-name/ro/roc/package.nix                | 0
 pkgs/by-name/sp/speedify/package.nix           | 0
 3 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 nixos/modules/services/networking/speedify.nix
 mode change 100755 => 100644 pkgs/by-name/ro/roc/package.nix
 mode change 100755 => 100644 pkgs/by-name/sp/speedify/package.nix

diff --git a/nixos/modules/services/networking/speedify.nix b/nixos/modules/services/networking/speedify.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
old mode 100755
new mode 100644
