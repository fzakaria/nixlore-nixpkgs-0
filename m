From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flightgear: 2024.1.3 -> 2024.1.4
Date: Sun, 01 Feb 2026 04:41:24 +0000
Message-ID: <485837.patch.ca62868103b6@nixpkgs.nixlore.dev>
In-Reply-To: <485837@nixpkgs.nixlore.dev>
References: <485837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485837/commits/ca62868103b650caf9c4a5ac773bb56c054be2c5
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.flightgear.org/download/releases/2024-1-4/
---
 pkgs/by-name/fl/flightgear/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 602508d0b265..0ce01b056ddd 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -33,7 +33,7 @@
 }:
 
 let
-  version = "2024.1.3";
+  version = "2024.1.4";
   data = stdenv.mkDerivation rec {
     pname = "flightgear-data";
     inherit version;
@@ -42,7 +42,7 @@ let
       owner = "flightgear";
       repo = "fgdata";
       tag = version;
-      hash = "sha256-LNHO/W8p4b8fYcehdfVecldKQ9uJp1zlg60xdgDC45c=";
+      hash = "sha256-0cIOyQhw/+jqwO1OddBC09ZnvrmtyjSoMhcu1tuwx4k=";
     };
 
     dontUnpack = true;
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     owner = "flightgear";
     repo = "flightgear";
     tag = version;
-    hash = "sha256-m4bbWwMXwKJrMkb6svGrIZhcsPghrTMgFs8JCx3Wn/A=";
+    hash = "sha256-s897bsHsVP0OAcrwDVRTPz3YNJkynyErJpH18oLPl3Y=";
   };
 
   nativeBuildInputs = [
