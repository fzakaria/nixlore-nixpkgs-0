From: "ISHANSH LAL (a.K.a t-RED)" <61790879+lalishansh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jai: 0.2.025 -> 0.2.026
Date: Thu, 12 Mar 2026 19:40:19 +0000
Message-ID: <499355.patch.b18a1d0c25e5@nixpkgs.nixlore.dev>
In-Reply-To: <499355@nixpkgs.nixlore.dev>
References: <499355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499355/commits/b18a1d0c25e5370742f6738d21143fa3c9a79fc0
X-GitHub-Login: lalishansh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jai/package.nix b/pkgs/by-name/ja/jai/package.nix
index d21c2d9cefb0..ce5dc1e234f9 100644
--- a/pkgs/by-name/ja/jai/package.nix
+++ b/pkgs/by-name/ja/jai/package.nix
@@ -9,7 +9,7 @@
 let
   pname = "jai";
   minor = "2";
-  patch = "025";
+  patch = "026";
   version = "0.${minor}.${patch}";
   zipName = "jai-beta-${minor}-${patch}.zip";
   jai = stdenv.mkDerivation {
@@ -20,7 +20,7 @@ let
           nix-store --add-fixed sha256 ${zipName}
       '';
       name = zipName;
-      sha256 = "sha256-pr43599kdVne9USVvb9p35SYQk2zkT03pO66UGl9IuQ=";
+      sha256 = "sha256-iWPMVGzcDlR3cP4ruPZJBAAdvFLZeM8+pCxbsSk2ZLw=";
     };
     nativeBuildInputs = [ unzip ];
     buildCommand = "unzip $src -d $out";
