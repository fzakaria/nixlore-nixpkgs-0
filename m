From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qidi-studio: 2.04.01.11 > 2.05.01.52
Date: Sat, 14 Mar 2026 11:44:33 +0000
Message-ID: <499804.patch.55633938af62@nixpkgs.nixlore.dev>
In-Reply-To: <499804@nixpkgs.nixlore.dev>
References: <499804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499804/commits/55633938af6286f39a275b2d3015ab7c5d8c7a1b
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qidi-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qi/qidi-studio/package.nix b/pkgs/by-name/qi/qidi-studio/package.nix
index dea95d34063b..78e70b4c62cd 100644
--- a/pkgs/by-name/qi/qidi-studio/package.nix
+++ b/pkgs/by-name/qi/qidi-studio/package.nix
@@ -7,11 +7,11 @@
 }:
 let
   pname = "qidi-studio";
-  version = "2.04.01.11";
+  version = "2.05.01.52";
 
   src = fetchurl {
     url = "https://github.com/QIDITECH/QIDIStudio/releases/download/v${version}/QIDIStudio_v0${version}_Ubuntu24.AppImage";
-    hash = "sha256-+Uj0S4BOASST+3MqcFNdW1dBQeMxNC5btMUiNVxFs3g=";
+    hash = "sha256-ikLqTei2smj++AbzNOOwW5PGy2zxmdAvXUQJ1YQ4zMU=";
   };
 
   appimageContents = appimageTools.extract {
