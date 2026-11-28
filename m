From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tutanota-desktop: 361.261006.0 -> 371.261123.0
Date: Sat, 28 Nov 2026 20:31:56 +0000
Message-ID: <594703.patch.b0292e24401b@nixpkgs.nixlore.dev>
In-Reply-To: <594703@nixpkgs.nixlore.dev>
References: <594703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594703/commits/b0292e24401bb241156fc35b7baa1c809678a6b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c655b4a981b029affaa2c8274b6570e421d2dba)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index d0fba1dd0d6a..f44e52240769 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "tutanota-desktop";
-  version = "361.261006.0";
+  version = "371.261123.0";
 
   linuxSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-QkBFjoX9Dcc1Gr6UAmMX4GmM0HMNwW9kK5y+xyOqFGg=";
+    hash = "sha256-amk1qmbgkv9QebEwxtDpW7ploFF+ldvr2YXsXyrViWI=";
   };
 
   darwinSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-mac.dmg";
-    hash = "sha256-Mejw445xMxG+5Y+AFizy2JwGFdkxrKsPCchcB1Rrb74=";
+    hash = "sha256-gFXs01HKMHh7njWT2FeB0JuIUZLEPam9mYKqRSWEKO0=";
   };
 
   passthru.updateScript = ./update.sh;
