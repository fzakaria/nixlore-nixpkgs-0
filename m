From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootstrap-studio: 7.1.2 -> 8.0.1
Date: Wed, 11 Feb 2026 00:39:14 +0000
Message-ID: <489261.patch.7203d4b8797a@nixpkgs.nixlore.dev>
In-Reply-To: <489261@nixpkgs.nixlore.dev>
References: <489261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489261/commits/7203d4b8797aa52a5ea5b2913ecf4eb9d16c82bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootstrap-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bootstrap-studio/package.nix b/pkgs/by-name/bo/bootstrap-studio/package.nix
index 481047cfc55d..e87f0ed7dd3e 100644
--- a/pkgs/by-name/bo/bootstrap-studio/package.nix
+++ b/pkgs/by-name/bo/bootstrap-studio/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "bootstrap-studio";
-  version = "7.1.2";
+  version = "8.0.1";
   src = fetchurl {
     url = "https://releases.bootstrapstudio.io/${version}/Bootstrap%20Studio.AppImage";
-    sha256 = "sha256-tn5MkRSS2SLqVU5SQOH0WYN15wll7nREFA9rkXTPAtQ=";
+    sha256 = "sha256-uVeD6g3A9ITKkBp3AxTPUM3nyhCbW79gPVTU7bIDmhs=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
