From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.20.0-unstable-2025-05-23 -> 1.22.0-unstable-2025-11-10
Date: Tue, 11 Nov 2025 22:42:48 +0000
Message-ID: <460792.patch.1025e22bc36a@nixpkgs.nixlore.dev>
In-Reply-To: <460792@nixpkgs.nixlore.dev>
References: <460792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460792/commits/1025e22bc36ab78cf1a79b8fefc5f27408139232
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index f76a143c8649..79c1c8bd0071 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.20.0-unstable-2025-05-23";
+  version = "1.22.0-unstable-2025-11-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "2d24ef2972a709f870cc3f73853158fa2376f37d";
-    hash = "sha256-8FtY9W51Y0cLD61GHGz83TWoSyUuRfXEaAuEBKcFKRU=";
+    rev = "76cc6cf03507429c5a136cb50d83a14e05430fcd";
+    hash = "sha256-0kxgfuqBoqhT9/D04bHj0Nd0yUYJUa39rSoxTovV6xE=";
   };
 
   makeFlags = [
