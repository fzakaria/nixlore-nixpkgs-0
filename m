From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starc: 0.8.0 -> 0.8.1
Date: Tue, 03 Mar 2026 13:11:56 +0000
Message-ID: <496214.patch.148787bb06c8@nixpkgs.nixlore.dev>
In-Reply-To: <496214@nixpkgs.nixlore.dev>
References: <496214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496214/commits/148787bb06c81eefd64b1aa7ef368c266e07b643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starc/package.nix b/pkgs/by-name/st/starc/package.nix
index 730a9fecc145..a6b4efa1ba58 100644
--- a/pkgs/by-name/st/starc/package.nix
+++ b/pkgs/by-name/st/starc/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "starc";
-  version = "0.8.0";
+  version = "0.8.1";
   src = fetchurl {
     url = "https://github.com/story-apps/starc/releases/download/v${version}/starc-setup.AppImage";
-    hash = "sha256-0lD2mpHslOGgvGG8edPqlhyNi9ewzSgN+Eaabbcs7CI=";
+    hash = "sha256-1fN4C8mo7xgSjF1tJPz1BnY4jyx5vydRpR9sa4A0P/Y=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
