From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaharbor: drop unused typescript_7 from nativeBuildInputs
Date: Mon, 07 Sep 2026 17:56:50 +0000
Message-ID: <560969.patch.008162aeecce@nixpkgs.nixlore.dev>
In-Reply-To: <560969@nixpkgs.nixlore.dev>
References: <560969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560969/commits/008162aeecceac8834d8824272acdf23a81551d6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tsc` command runs through `npm run build`:
https://github.com/MediaHarbor/mediaharbor/blob/v2.1.0/package.json#L7
---
 pkgs/by-name/me/mediaharbor/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index 00aca70d202a..2e02f05de423 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -20,7 +20,6 @@
   pango,
   pkg-config,
   rustPlatform,
-  typescript_7,
   webkitgtk_4_1,
   wrapGAppsHook4,
   zlib,
@@ -59,7 +58,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     pkg-config
-    typescript_7
     wrapGAppsHook4
   ];
 
