From: "Amelia Dobis" <22934557+dobios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firrtl: 1.5.3 -> 1.5.6
Date: Thu, 20 Aug 2026 22:53:38 +0000
Message-ID: <554843.patch.db35b338bdb8@nixpkgs.nixlore.dev>
In-Reply-To: <554843@nixpkgs.nixlore.dev>
References: <554843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554843/commits/db35b338bdb8243e793aa7f9d794c7ab911ceab3
X-GitHub-Login: dobios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating only to 1.5.6, as 1.6.0 was not an official release.
---
 pkgs/by-name/fi/firrtl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firrtl/package.nix b/pkgs/by-name/fi/firrtl/package.nix
index c2b6e7b87b3f..bd8ec6e5eb38 100644
--- a/pkgs/by-name/fi/firrtl/package.nix
+++ b/pkgs/by-name/fi/firrtl/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "firrtl";
-  version = "1.6.0";
+  version = "1.5.6";
   scalaVersion = "2.13"; # pin, for determinism
 
   deps = stdenv.mkDerivation {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
       cp $(< deps) $out/share/java
     '';
     outputHashMode = "recursive";
-    outputHash = "sha256-gAdGGsFXPktqPPUEXD373e6R9psaeESZdpZTnMElGAc=";
+    outputHash = "sha256-afxA+QffQpt/sGA/Ri9RFMePAv4h9KoPqK5Mi5IusDc=";
   };
 
   nativeBuildInputs = [
