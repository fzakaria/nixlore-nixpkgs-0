From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexoptix-app: 5.57.0-latest -> 5.68.0-latest
Date: Wed, 23 Sep 2026 12:34:16 +0000
Message-ID: <566178.patch.09ad01139512@nixpkgs.nixlore.dev>
In-Reply-To: <566178@nixpkgs.nixlore.dev>
References: <566178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566178/commits/09ad0113951219719b779973557bb468dd481abe
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexoptix-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexoptix-app/package.nix b/pkgs/by-name/fl/flexoptix-app/package.nix
index 4ab964d27674..13f3472feb4a 100644
--- a/pkgs/by-name/fl/flexoptix-app/package.nix
+++ b/pkgs/by-name/fl/flexoptix-app/package.nix
@@ -7,12 +7,12 @@
 }:
 let
   pname = "flexoptix-app";
-  version = "5.57.0-latest";
+  version = "5.68.0-latest";
 
   src = fetchurl {
     name = "${pname}-${version}.AppImage";
     url = "https://flexbox.reconfigure.me/download/electron/linux/x64/FLEXOPTIX%20App.${version}.AppImage";
-    hash = "sha256-wTrvteIXiCMk4y2JnXodn5o89XJrLGHxOpHmma4SQXY=";
+    hash = "sha256-YHAn1ebD1VWCnQedfoh/IU95j1vUPe2nA/x9ZUNm6Ww=";
   };
 
   udevRules = fetchurl {
