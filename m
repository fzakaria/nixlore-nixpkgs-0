From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/99] ocamlPackages.unionFind: 20220122 -> 20250818
Date: Tue, 23 Sep 2025 10:22:49 +0000
Message-ID: <445493.patch.02163d660cf6@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/02163d660cf698fd27b8e3dfa00d302eb1ef3606
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/unionFind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/unionFind/default.nix b/pkgs/development/ocaml-modules/unionFind/default.nix
index 3e374acfe6c2..9bb7fcb95cdf 100644
--- a/pkgs/development/ocaml-modules/unionFind/default.nix
+++ b/pkgs/development/ocaml-modules/unionFind/default.nix
@@ -6,7 +6,7 @@
 
 buildDunePackage rec {
   pname = "unionFind";
-  version = "20220122";
+  version = "20250818";
 
   useDune2 = true;
   minimalOCamlVersion = "4.05";
@@ -16,7 +16,7 @@ buildDunePackage rec {
     owner = "fpottier";
     repo = pname;
     rev = version;
-    sha256 = "sha256:0hdh56rbg8vfjd61q09cbmh8l5wmry5ykivg7gsm0v5ckkb3531r";
+    sha256 = "sha256-q/3Wx2/JvFO3m51OvMwO6bz+s7+4Vjs4pFgy5+OinNo=";
   };
 
   meta = {
