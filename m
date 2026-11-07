From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelfmark: 1.4.0 -> 1.6.1
Date: Sat, 07 Nov 2026 23:56:48 +0000
Message-ID: <584751.patch.3ca8f34defe6@nixpkgs.nixlore.dev>
In-Reply-To: <584751@nixpkgs.nixlore.dev>
References: <584751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584751/commits/3ca8f34defe67744e526218e075d014d7107a62f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/calibrain/shelfmark/releases/tag/v1.5.0
https://github.com/calibrain/shelfmark/releases/tag/v1.5.1
https://github.com/calibrain/shelfmark/releases/tag/v1.6.0
https://github.com/calibrain/shelfmark/releases/tag/v1.6.1
---
 pkgs/by-name/sh/shelfmark/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 741fcf58f7d5..82536bbf319b 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -34,18 +34,20 @@ let
     qbittorrent-api
     transmission-rpc
     authlib
+    joserfc
     apprise
     httpx
     h2
+    publicsuffixlist
   ];
 
-  version = "1.4.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${version}";
-    hash = "sha256-Q1fsrcF1TbBUvC8z4ofYuDvzcMTSiRVwzqqxz0LL9/g=";
+    hash = "sha256-/AF+Uzu+P7yKFiC8lIN6EBbDVdbqs174HMkivb9/+gE=";
   };
 
   frontend = buildNpmPackage (finalAttrs: {
@@ -54,7 +56,7 @@ let
 
     sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
-    npmDepsHash = "sha256-nRCQhm++Ftpt0Xy5umouLjkRBWP97+3eixiRQ5NE6nI=";
+    npmDepsHash = "sha256-YhYzzLRJkRG56N1xmRC8GHIaiJP3rQakO4RSYK0mZWA=";
 
     installPhase = ''
       runHook preInstall
