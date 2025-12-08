From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.22.0-unstable-2025-11-10 -> 1.22.0-unstable-2025-12-01
Date: Mon, 08 Dec 2025 06:46:42 +0000
Message-ID: <468890.patch.3d57dbbb5a53@nixpkgs.nixlore.dev>
In-Reply-To: <468890@nixpkgs.nixlore.dev>
References: <468890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468890/commits/3d57dbbb5a5334af9d53a7b6333befbc38236a24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index 79c1c8bd0071..e4cf51cfc25b 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.22.0-unstable-2025-11-10";
+  version = "1.22.0-unstable-2025-12-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "76cc6cf03507429c5a136cb50d83a14e05430fcd";
-    hash = "sha256-0kxgfuqBoqhT9/D04bHj0Nd0yUYJUa39rSoxTovV6xE=";
+    rev = "a7b711dfd74871e9985ba3b2fe2c15048a928aaf";
+    hash = "sha256-M0abYzsWxGHgwQEobhLKIIKj3XeDxmZBN+5+UER4c9k=";
   };
 
   makeFlags = [
