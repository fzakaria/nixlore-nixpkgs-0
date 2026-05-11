From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dablin: remove unused pcre dependency
Date: Mon, 11 May 2026 21:27:17 +0000
Message-ID: <519156.patch.574e3c6cefa7@nixpkgs.nixlore.dev>
In-Reply-To: <519156@nixpkgs.nixlore.dev>
References: <519156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519156/commits/574e3c6cefa79da2f659ab82bb37494aee8eab74
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dablin/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/da/dablin/package.nix b/pkgs/by-name/da/dablin/package.nix
index 644c13ee5b0c..bddcbf70b9bc 100644
--- a/pkgs/by-name/da/dablin/package.nix
+++ b/pkgs/by-name/da/dablin/package.nix
@@ -8,7 +8,6 @@
   SDL2,
   gtkmm3,
   faad2,
-  pcre,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     mpg123
     SDL2
     gtkmm3
-    pcre
   ];
 
   meta = {
