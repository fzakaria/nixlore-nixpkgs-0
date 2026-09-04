From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherrytree: remove unused gtksourceviewmm dependency
Date: Fri, 04 Sep 2026 20:14:53 +0000
Message-ID: <559992.patch.7621b0cdb300@nixpkgs.nixlore.dev>
In-Reply-To: <559992@nixpkgs.nixlore.dev>
References: <559992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559992/commits/7621b0cdb300c9da4c404570a53739d322d2c9cc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped upstream in version 1.2.0 [1].

[1] https://github.com/giuspen/cherrytree/blob/0445ed0df7192daee8c1446070364a5fc456eabd/changelog.txt#L155
---
 pkgs/by-name/ch/cherrytree/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ch/cherrytree/package.nix b/pkgs/by-name/ch/cherrytree/package.nix
index 94acf177de62..2b18d23122b7 100644
--- a/pkgs/by-name/ch/cherrytree/package.nix
+++ b/pkgs/by-name/ch/cherrytree/package.nix
@@ -8,7 +8,6 @@
   wrapGAppsHook3,
   gtkmm3,
   gtksourceview4,
-  gtksourceviewmm,
   gspell,
   libxmlxx,
   sqlite,
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtkmm3
     gtksourceview4
-    gtksourceviewmm
     gspell
     libxmlxx
     sqlite
