From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panoply: 5.10.4 -> 5.10.5
Date: Mon, 07 Dec 2026 18:37:25 +0000
Message-ID: <598874.patch.d1929ec02106@nixpkgs.nixlore.dev>
In-Reply-To: <598874@nixpkgs.nixlore.dev>
References: <598874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598874/commits/d1929ec0210662d3559398eb29a4b335922b06a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88d814baed3ada84d7dc68329b39324603564983)
---
 pkgs/by-name/pa/panoply/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/panoply/package.nix b/pkgs/by-name/pa/panoply/package.nix
index 5f959122fdae..92bfc7de9279 100644
--- a/pkgs/by-name/pa/panoply/package.nix
+++ b/pkgs/by-name/pa/panoply/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "panoply";
-  version = "5.10.4";
+  version = "5.10.5";
 
   src = fetchurl {
     url = "https://www.giss.nasa.gov/tools/panoply/download/PanoplyJ-${version}.tgz";
-    hash = "sha256-6z9Sb6OmAE4KL+ZMlfE2QiFcRHnvdR6MKffg6+l7IPY=";
+    hash = "sha256-/9nWSGe1RcakC0vXt7qrSJuY6S6rHzW8oz9lC4g7+hM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
