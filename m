From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adw-bluetooth: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:22:17 +0000
Message-ID: <560519.patch.7df5aa9f34db@nixpkgs.nixlore.dev>
In-Reply-To: <560519@nixpkgs.nixlore.dev>
References: <560519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560519/commits/7df5aa9f34db6778ea4f0ce0528b65dbcf54442c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adw-bluetooth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
index 72ac45ef1a5b..f227154b01f0 100644
--- a/pkgs/by-name/ad/adw-bluetooth/package.nix
+++ b/pkgs/by-name/ad/adw-bluetooth/package.nix
@@ -7,7 +7,7 @@
   ninja,
   pkg-config,
   blueprint-compiler,
-  typescript_5,
+  typescript_7,
   desktop-file-utils,
   wrapGAppsHook4,
   gjs,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     blueprint-compiler
-    typescript_5
+    typescript_7
     desktop-file-utils
     wrapGAppsHook4
   ];
