From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geant4: 11.4.3 -> 11.5.0
Date: Mon, 07 Dec 2026 02:13:42 +0000
Message-ID: <598557.patch.c0c154ebf99a@nixpkgs.nixlore.dev>
In-Reply-To: <598557@nixpkgs.nixlore.dev>
References: <598557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598557/commits/c0c154ebf99a86caede6960b8f452405e8f6f724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geant4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index c725ef07ec1b..09fe935aa0d1 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -38,12 +38,12 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "11.4.3";
+  version = "11.5.0";
   pname = "geant4";
 
   src = fetchurl {
     url = "https://cern.ch/geant4-data/releases/geant4-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-8ZK9WApuOk9gYADoHD99cIlkTeKQakIjPZ8iO3S0qUQ=";
+    hash = "sha256-FMOKRo2nWJjQGYF7VuHqPP+vlUz0PlEDOMiDdFo01mM=";
   };
 
   # Fix broken paths in a .pc
