From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panoply: 5.10.2 -> 5.10.3
Date: Sun, 01 Nov 2026 12:44:01 +0000
Message-ID: <581733.patch.a5025c24f49c@nixpkgs.nixlore.dev>
In-Reply-To: <581733@nixpkgs.nixlore.dev>
References: <581733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581733/commits/a5025c24f49ce41afc95d729fe3eb9ec59d17b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panoply/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/panoply/package.nix b/pkgs/by-name/pa/panoply/package.nix
index 0479e209d34c..d74dd291c521 100644
--- a/pkgs/by-name/pa/panoply/package.nix
+++ b/pkgs/by-name/pa/panoply/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "panoply";
-  version = "5.10.2";
+  version = "5.10.3";
 
   src = fetchurl {
     url = "https://www.giss.nasa.gov/tools/panoply/download/PanoplyJ-${version}.tgz";
-    hash = "sha256-prO8DSyGrnQRJQHXwbynPOcZEQZOZGPGk0MnLC2uHNg=";
+    hash = "sha256-/cmuXHOa9f/2C7tNdvEW8mtM5K0f4VW5AypAI+MoTh0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
