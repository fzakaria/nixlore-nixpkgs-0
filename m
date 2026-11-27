From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panoply: 5.10.3 -> 5.10.4
Date: Fri, 27 Nov 2026 12:51:26 +0000
Message-ID: <594085.patch.241ace884429@nixpkgs.nixlore.dev>
In-Reply-To: <594085@nixpkgs.nixlore.dev>
References: <594085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594085/commits/241ace8844299ad2851b84889c356254a64ac84c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panoply/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/panoply/package.nix b/pkgs/by-name/pa/panoply/package.nix
index d74dd291c521..5f959122fdae 100644
--- a/pkgs/by-name/pa/panoply/package.nix
+++ b/pkgs/by-name/pa/panoply/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "panoply";
-  version = "5.10.3";
+  version = "5.10.4";
 
   src = fetchurl {
     url = "https://www.giss.nasa.gov/tools/panoply/download/PanoplyJ-${version}.tgz";
-    hash = "sha256-/cmuXHOa9f/2C7tNdvEW8mtM5K0f4VW5AypAI+MoTh0=";
+    hash = "sha256-6z9Sb6OmAE4KL+ZMlfE2QiFcRHnvdR6MKffg6+l7IPY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
