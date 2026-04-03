From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pikchr: 0-unstable-2026-01-02 -> 0-unstable-2026-04-03
Date: Fri, 03 Apr 2026 23:09:39 +0000
Message-ID: <506433.patch.39197fac4958@nixpkgs.nixlore.dev>
In-Reply-To: <506433@nixpkgs.nixlore.dev>
References: <506433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506433/commits/39197fac4958654f18e8b41b2b9e2ad7884b8481
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikchr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pikchr/package.nix b/pkgs/by-name/pi/pikchr/package.nix
index 903f2e0634d3..9364a734a9ab 100644
--- a/pkgs/by-name/pi/pikchr/package.nix
+++ b/pkgs/by-name/pi/pikchr/package.nix
@@ -10,12 +10,12 @@
 stdenv.mkDerivation {
   pname = "pikchr";
   # To update, use the last check-in in https://pikchr.org/home/timeline?r=trunk
-  version = "0-unstable-2026-01-02";
+  version = "0-unstable-2026-04-03";
 
   src = fetchfossil {
     url = "https://pikchr.org/home";
-    rev = "ec28d04c3ec6fb76";
-    hash = "sha256-L9o/CIomXfotltoBdDsm5uocBVj4UnkGBk6ySySmvaw=";
+    rev = "a7f1c35bc0448daf";
+    hash = "sha256-Yxp1jvxxXQsdljsvw1ed4XfOvGwbwWIeCfYEQ6D9Zqc=";
   };
 
   # can't open generated html files
