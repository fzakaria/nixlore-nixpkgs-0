From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-vb: 0-unstable-2026-08-23 -> 0-unstable-2026-10-12
Date: Mon, 12 Oct 2026 04:28:35 +0000
Message-ID: <573068.patch.de0671815d95@nixpkgs.nixlore.dev>
In-Reply-To: <573068@nixpkgs.nixlore.dev>
References: <573068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573068/commits/de0671815d95b77d3c913272fd177fcb9eb4966a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
index 4bcdb8c68117..4b8c3c0c86a9 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-vb";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-10-12";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-vb-libretro";
-    rev = "83ed42608601fb7b01d41e4f8fb2007a37b8c84e";
-    hash = "sha256-ctjoQHdrZdb0QVxEpcsfhbqYrNp5R8oaC6xNrYxBG7g=";
+    rev = "d5ae54c8e23b573a3b34e888b2d48a588027e92c";
+    hash = "sha256-U8/pGAm4ChK24Fhe7hYJtyRkNQI6RHZU/0IAbd/ZoYQ=";
   };
 
   makefile = "Makefile";
