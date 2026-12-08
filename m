From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: 371.261123.0 -> 375.261202.1
Date: Tue, 08 Dec 2026 23:08:13 +0000
Message-ID: <599625.patch.8630479abc62@nixpkgs.nixlore.dev>
In-Reply-To: <599625@nixpkgs.nixlore.dev>
References: <599625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599625/commits/8630479abc624ade774e3aa5040765cdc489c313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0289412d74fe244df1d14d541739a1b8d5408c8c)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 7ce89e3743ac..a1eef5f13641 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "tutanota-desktop";
-  version = "371.261123.0";
+  version = "375.261202.1";
 
   linuxSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-amk1qmbgkv9QebEwxtDpW7ploFF+ldvr2YXsXyrViWI=";
+    hash = "sha256-Wg9waDVYL/Qia4Ijea/RUVU8mGs6jK+LHBKnJbM/wao=";
   };
 
   darwinSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-mac.dmg";
-    hash = "sha256-gFXs01HKMHh7njWT2FeB0JuIUZLEPam9mYKqRSWEKO0=";
+    hash = "sha256-r1CzoFftdURok9WmmOV9nequh3kILhMJqcicPmVFYy0=";
   };
 
   passthru.updateScript = ./update.sh;
