From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] runescape: add maintainer iedame
Date: Wed, 20 Aug 2025 16:44:02 +0000
Message-ID: <435319.patch.25c9b81ba81b@nixpkgs.nixlore.dev>
In-Reply-To: <435319@nixpkgs.nixlore.dev>
References: <435319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435319/commits/25c9b81ba81be9e3a2bf7fe6d0e69452fdfa8d4b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runescape/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index f7231fd44cf4..f097ee43ca31 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -99,7 +99,10 @@ let
       homepage = "https://www.runescape.com/";
       sourceProvenance = with sourceTypes; [ binaryNativeCode ];
       license = licenses.unfree;
-      maintainers = with maintainers; [ grburst ];
+      maintainers = with maintainers; [
+        grburst
+        iedame
+      ];
       platforms = [ "x86_64-linux" ];
     };
   };
@@ -149,7 +152,10 @@ buildFHSEnv {
     description = "RuneScape Game Client (NXT) - Launcher for RuneScape 3";
     homepage = "https://www.runescape.com/";
     license = licenses.unfree;
-    maintainers = with maintainers; [ grburst ];
+    maintainers = with maintainers; [
+      grburst
+      iedame
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
