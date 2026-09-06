From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaharbor: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:55:26 +0000
Message-ID: <560537.patch.0af243e497f8@nixpkgs.nixlore.dev>
In-Reply-To: <560537@nixpkgs.nixlore.dev>
References: <560537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560537/commits/0af243e497f8d05e0a44ceb8350865892e40097a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaharbor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index 94934424607e..00aca70d202a 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -20,7 +20,7 @@
   pango,
   pkg-config,
   rustPlatform,
-  typescript_5,
+  typescript_7,
   webkitgtk_4_1,
   wrapGAppsHook4,
   zlib,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     pkg-config
-    typescript_5
+    typescript_7
     wrapGAppsHook4
   ];
 
