From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josm: 19613 -> 19678
Date: Mon, 09 Nov 2026 20:31:38 +0000
Message-ID: <585678.patch.d84db11942b1@nixpkgs.nixlore.dev>
In-Reply-To: <585678@nixpkgs.nixlore.dev>
References: <585678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585678/commits/d84db11942b12274f96675a5ae541c2d9aff3027
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://josm.openstreetmap.de/wiki/Changelog
(cherry picked from commit cae99504749bf5f3beb53a287a1cb57e4130afdd)
---
 pkgs/by-name/jo/josm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index 15c014f74cdc..f2b393d00fed 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -11,20 +11,20 @@
 }:
 let
   pname = "josm";
-  version = "19613";
+  version = "19678";
   srcs = {
     jar = fetchurl {
       url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
-      hash = "sha256-e7qbXV61fbOQZy3c5XGmfenVzwsOj+YQxNveFfvlkHc=";
+      hash = "sha256-m64rKxBQAuSpSEQafopfpMGE98/d0DHZpk0YqNbWRf0=";
     };
     macosx = fetchurl {
       url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java21.zip";
-      hash = "sha256-9qSb8gGNuWhIIV/ZOtLTVnUAGME1HfGuA9zeatWLKmY=";
+      hash = "sha256-gXHfIZQplUJAUR45ICrP0ZoAsB5m38hUGqdGXgbC0Ow=";
     };
     pkg = fetchsvn {
       url = "https://josm.openstreetmap.de/svn/trunk/native/linux/tested";
       rev = version;
-      hash = "sha256-sAG9GI0SQpmdDqIXbSH/FN1io/QcsAJFv6/YT483aMA=";
+      hash = "sha256-luRlw0LPKDqQfk+vKYj/8oqgIIiV7eJT3u+TGrXin3A=";
     };
   };
 
