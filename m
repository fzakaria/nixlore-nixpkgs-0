From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl88x2bu: 0-unstable-2026-10-27 -> 0-unstable-2026-12-04
Date: Sun, 06 Dec 2026 21:26:06 +0000
Message-ID: <598467.patch.e540890da04a@nixpkgs.nixlore.dev>
In-Reply-To: <598467@nixpkgs.nixlore.dev>
References: <598467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598467/commits/e540890da04ad57cd58faca077fc135bf42eb8ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 97b3e12bb149..3e5e8b63fc3d 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "0-unstable-2026-10-27";
+  version = "0-unstable-2026-12-04";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RinCat";
     repo = "RTL88x2BU-Linux-Driver";
-    rev = "465ae7cb522a382adc85ea5c31f228af8d172148";
-    hash = "sha256-+UDY9B6ZjwkDNbVoYhpwAiZ+cLd72/LMp/mQ6LJN5+0=";
+    rev = "dbbd779cd59bcb65c2dd8e88182de810d27be1fd";
+    hash = "sha256-J8dOZbwuoR0SEYr0MY7SZhOoqSwD5pFdfuAdoF91ihs=";
   };
 
   prePatch = ''
