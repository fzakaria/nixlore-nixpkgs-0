From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-vb: 0-unstable-2026-10-12 -> 0-unstable-2026-12-03
Date: Tue, 08 Dec 2026 06:04:12 +0000
Message-ID: <599077.patch.63f649d37533@nixpkgs.nixlore.dev>
In-Reply-To: <599077@nixpkgs.nixlore.dev>
References: <599077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599077/commits/63f649d375337d0f19d67f49a495d7ebe16126fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
index 4b8c3c0c86a9..bc186e04306c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-vb.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-vb";
-  version = "0-unstable-2026-10-12";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-vb-libretro";
-    rev = "d5ae54c8e23b573a3b34e888b2d48a588027e92c";
-    hash = "sha256-U8/pGAm4ChK24Fhe7hYJtyRkNQI6RHZU/0IAbd/ZoYQ=";
+    rev = "3d8052cfee21bf3987545edc684c37f150155d4f";
+    hash = "sha256-bOunXXR9VhyYQuoilkm4LnPR5r6h4tybORCOUOAZtfY=";
   };
 
   makefile = "Makefile";
