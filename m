From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] [chore] python3Packages.plover: fix comment typo
Date: Mon, 01 Jun 2026 16:44:20 +0000
Message-ID: <526779.patch.e8e49a39637a@nixpkgs.nixlore.dev>
In-Reply-To: <526779@nixpkgs.nixlore.dev>
References: <526779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526779/commits/e8e49a39637a5850f85775217a4c42fccb18f1c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3df6649da63e864847973056b4415ec8ea40a37c)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8233e9101ef..1b30c8cf67e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12794,7 +12794,7 @@ self: super: with self; {
   plotpy = callPackage ../development/python-modules/plotpy { };
 
   # Plover 5 moves from PyQt5 to PySide6,
-  # which is a backward-incompatible change to praphical plugins.
+  # which is a backward-incompatible change to graphical plugins.
   # Use Plover 4 for now (2026-04-26),
   # as the upstream still warns about this in every Plover 5 release,
   # List of unsupported plugins:
