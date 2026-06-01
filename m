From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] [chore] python3Packages.plover: fix comment typo
Date: Mon, 01 Jun 2026 17:45:43 +0000
Message-ID: <526799.patch.c13e873f2763@nixpkgs.nixlore.dev>
In-Reply-To: <526799@nixpkgs.nixlore.dev>
References: <526799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526799/commits/c13e873f27630f055f19f35669457ce6d7c72e0a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3df6649da63e864847973056b4415ec8ea40a37c)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9610ddd70c37..40f41c008bd8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12171,7 +12171,7 @@ self: super: with self; {
   plotpy = callPackage ../development/python-modules/plotpy { };
 
   # Plover 5 moves from PyQt5 to PySide6,
-  # which is a backward-incompatible change to praphical plugins.
+  # which is a backward-incompatible change to graphical plugins.
   # Use Plover 4 for now (2026-04-26),
   # as the upstream still warns about this in every Plover 5 release,
   # List of unsupported plugins:
