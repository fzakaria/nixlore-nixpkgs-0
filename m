From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.26.32 -> 1.27.10
Date: Mon, 27 Jul 2026 16:32:30 +0000
Message-ID: <546356.patch.17ba975583d0@nixpkgs.nixlore.dev>
In-Reply-To: <546356@nixpkgs.nixlore.dev>
References: <546356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546356/commits/17ba975583d0169458b65540a88b84694412df7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 651da4ac1e95..eb3096da5395 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "remnote";
-  version = "1.26.32";
+  version = "1.27.10";
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${version}.AppImage";
-    hash = "sha256-NR6SdqtLyHLPLKedXIRADN6L/J5SWhnJkKNB4P3OmPM=";
+    hash = "sha256-FlfqI/Ej9lgzDiVzsbD6FJaGos9+JvN04lKTj3kHdIg=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
