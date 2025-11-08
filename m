From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.themes.geist: drop
Date: Sat, 08 Nov 2025 13:08:59 +0000
Message-ID: <459746.patch.a7b46a9bd9a7@nixpkgs.nixlore.dev>
In-Reply-To: <459746@nixpkgs.nixlore.dev>
References: <459746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459746/commits/a7b46a9bd9a7dd23f450b52a193892cda351a655
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the theme fails now for a while.
---
 .../web-apps/wordpress/packages/thirdparty.nix        | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix b/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix
index 62b2cf19103a..9ae93f6a4691 100644
--- a/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix
@@ -21,17 +21,6 @@
     meta.license = lib.licenses.agpl3Only;
   };
   themes = {
-    geist = stdenv.mkDerivation rec {
-      pname = "geist";
-      version = "2.0.3";
-      src = fetchzip {
-        inherit version;
-        name = pname;
-        url = "https://github.com/christophery/geist/archive/refs/tags/${version}.zip";
-        hash = "sha256-c85oRhqu5E5IJlpgqKJRQITur1W7x40obOvHZbPevzU=";
-      };
-      meta.license = lib.licenses.gpl2Only;
-    };
     proton = stdenv.mkDerivation rec {
       pname = "proton";
       version = "1.0.1";
