From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_mrustc:_0.11.2_=E2=86=92_0.12.0?=
Date: Sun, 01 Mar 2026 18:51:09 +0000
Message-ID: <495577.patch.1543fd7c805f@nixpkgs.nixlore.dev>
In-Reply-To: <495577@nixpkgs.nixlore.dev>
References: <495577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495577/commits/1543fd7c805f443d3f2369f4d635e14bfc880625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mrustc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/mrustc/default.nix b/pkgs/development/compilers/mrustc/default.nix
index c08248d9b5fc..27bab1a94b9f 100644
--- a/pkgs/development/compilers/mrustc/default.nix
+++ b/pkgs/development/compilers/mrustc/default.nix
@@ -6,9 +6,9 @@
 }:
 
 let
-  version = "0.11.2";
+  version = "0.12.0";
   tag = "v${version}";
-  rev = "b6754f574f8846eb842feba4ccbeeecb10bdfacc";
+  rev = "2d14b09a7e75166bec4413f48f61e3b3cd4de8ca";
 in
 
 stdenv.mkDerivation rec {
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "thepowersgang";
     repo = "mrustc";
     rev = tag;
-    hash = "sha256-HW9+2mXri3ismeNeaDoTsCY6lxeH8AELegk+YbIn7Jw=";
+    hash = "sha256-wqHTTnk9c1khLsN6e0v703tUoTlpncMwZPXTKEVZ33s=";
   };
 
   postPatch = ''
