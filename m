From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jan: 0.6.10 -> 0.7.4
Date: Thu, 02 Oct 2025 13:01:32 +0000
Message-ID: <447986.patch.c5b3ffdea6b4@nixpkgs.nixlore.dev>
In-Reply-To: <447986@nixpkgs.nixlore.dev>
References: <447986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447986/commits/c5b3ffdea6b42bb746c36fb92be13ecd32386798
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index d10693fc1729..54444e24c2d7 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "Jan";
-  version = "0.6.10";
+  version = "0.7.4";
   src = fetchurl {
     url = "https://github.com/menloresearch/jan/releases/download/v${version}/jan_${version}_amd64.AppImage";
-    hash = "sha256-eag8c/Jp2ahV71kEuFoT2rmz0S9RPbiqy5YBO0Z+ICY=";
+    hash = "sha256-d4GFIiGkdV36Cfpv6LTrFAzqmFMolyFdtdq1AjKteM0=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
