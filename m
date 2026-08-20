From: "Amelia Dobis" <22934557+dobios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firrtl: 1.5.3 -> 1.6.0
Date: Thu, 20 Aug 2026 22:53:37 +0000
Message-ID: <554843.patch.f9fb2cf3d05a@nixpkgs.nixlore.dev>
In-Reply-To: <554843@nixpkgs.nixlore.dev>
References: <554843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554843/commits/f9fb2cf3d05a003d92404a931f02c15b7e980cd8
X-GitHub-Login: dobios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firrtl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firrtl/package.nix b/pkgs/by-name/fi/firrtl/package.nix
index 7448ffec865b..c2b6e7b87b3f 100644
--- a/pkgs/by-name/fi/firrtl/package.nix
+++ b/pkgs/by-name/fi/firrtl/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "firrtl";
-  version = "1.5.3";
+  version = "1.6.0";
   scalaVersion = "2.13"; # pin, for determinism
 
   deps = stdenv.mkDerivation {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
       cp $(< deps) $out/share/java
     '';
     outputHashMode = "recursive";
-    outputHash = "sha256-xy3zdJZk6Q2HbEn5tRQ9Z0AjyXEteXepoWDaATjiUUw=";
+    outputHash = "sha256-gAdGGsFXPktqPPUEXD373e6R9psaeESZdpZTnMElGAc=";
   };
 
   nativeBuildInputs = [
