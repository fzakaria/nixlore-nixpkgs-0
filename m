From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] tutanota-desktop: 371.261123.0 -> 375.261202.1
Date: Wed, 09 Dec 2026 16:42:27 +0000
Message-ID: <599916.patch.0289412d74fe@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/0289412d74fe244df1d14d541739a1b8d5408c8c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
