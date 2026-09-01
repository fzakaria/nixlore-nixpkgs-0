From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] mediaharbor: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:23 +0000
Message-ID: <558890.patch.4e1f377d2aa5@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/4e1f377d2aa55481476db4f22d5c0639bcbae2cd
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaharbor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index f4fce6ba9be8..94934424607e 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -20,7 +20,7 @@
   pango,
   pkg-config,
   rustPlatform,
-  typescript,
+  typescript_5,
   webkitgtk_4_1,
   wrapGAppsHook4,
   zlib,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     pkg-config
-    typescript
+    typescript_5
     wrapGAppsHook4
   ];
 
