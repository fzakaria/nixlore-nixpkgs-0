From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heptabase: 1.75.7 -> 1.81.4
Date: Sun, 21 Dec 2025 16:55:50 +0000
Message-ID: <473016.patch.8a0a755b075c@nixpkgs.nixlore.dev>
In-Reply-To: <473016@nixpkgs.nixlore.dev>
References: <473016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473016/commits/8a0a755b075cb528753a43e3b0dcd56260857291
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heptabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
index 3215af4c1e9b..04c71c2175da 100644
--- a/pkgs/by-name/he/heptabase/package.nix
+++ b/pkgs/by-name/he/heptabase/package.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "heptabase";
-  version = "1.75.7";
+  version = "1.81.4";
   src = fetchurl {
     url = "https://github.com/heptameta/project-meta/releases/download/v${version}/Heptabase-${version}.AppImage";
-    hash = "sha256-XGbkfjmceb+IFl3sERpd8zqdTQQAkpiyTxZDoIyoFmY=";
+    hash = "sha256-DKEM/1BE4uQ3eFNMafrtRf7ZFcUCaQkif8RfmkZ5JjI=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
