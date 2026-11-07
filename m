From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-10-26 -> 0-unstable-2026-11-07
Date: Sat, 07 Nov 2026 18:06:33 +0000
Message-ID: <584612.patch.c4c0b17f81e6@nixpkgs.nixlore.dev>
In-Reply-To: <584612@nixpkgs.nixlore.dev>
References: <584612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584612/commits/c4c0b17f81e68b57002237f1daa940290e4236c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index 90ffacd08993..e5f45c4d94a3 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-11-07";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "993403d0332946b8aa6abab56fbd9864498790a1";
-    hash = "sha256-UZUbu6OVAQ/2esjAUmKYxWn3Cs9IsF7+U+D4IKHm4XA=";
+    rev = "dff0ba63654f4e93a24182e8aa018b174357a3e8";
+    hash = "sha256-jtkNbBQ/kwhhWQLb2I5W4ofNNiWB5Yuu4QaYgT1eqCk=";
   };
 
   makefile = "Makefile";
