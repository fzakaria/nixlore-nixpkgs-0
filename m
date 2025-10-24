From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifast: 25.08 -> 26.01
Date: Fri, 24 Oct 2025 08:47:29 +0000
Message-ID: <455169.patch.f89cd37e1333@nixpkgs.nixlore.dev>
In-Reply-To: <455169@nixpkgs.nixlore.dev>
References: <455169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455169/commits/f89cd37e1333657a7061f8488c2169e6134bbcb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index 3322885cf321..7489564f5d13 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -45,11 +45,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "verifast";
-  version = "25.08";
+  version = "26.01";
 
   src = fetchurl {
     url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-linux.tar.gz";
-    sha256 = "sha256-HkABnWrdkb9yFByG9AB/L+Hu9n9FPLf7jx9at9MdUJ8=";
+    sha256 = "sha256-98sxa0gsURP+ZYAdRP8tLbFJC+B8LQXx3uNUfErag5A=";
   };
 
   dontConfigure = true;
