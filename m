From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requestly: 1.6.0 -> 26.6.29
Date: Mon, 22 Dec 2025 13:06:23 +0000
Message-ID: <473286.patch.c6c3547e07e8@nixpkgs.nixlore.dev>
In-Reply-To: <473286@nixpkgs.nixlore.dev>
References: <473286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473286/commits/c6c3547e07e8ea0ce18c23cbe95389e8292c113b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/requestly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/requestly/package.nix b/pkgs/by-name/re/requestly/package.nix
index 54e2893ed819..d712eb751d13 100644
--- a/pkgs/by-name/re/requestly/package.nix
+++ b/pkgs/by-name/re/requestly/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "requestly";
-  version = "1.6.0";
+  version = "26.6.29";
 
   src = fetchurl {
     url = "https://github.com/requestly/requestly-desktop-app/releases/download/v${version}/Requestly-${version}.AppImage";
-    hash = "sha256-aUhgn6QeCHcs3yi1KKzw+yOUucbTOeNqObTYZTkKqrs=";
+    hash = "sha256-TnHEt5CCGNb75KtDEzuDbkqba6V5Kqkl1JkPfHT6dPI=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
