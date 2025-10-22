From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puredata: 0.55-2 -> 0.56-1
Date: Wed, 22 Oct 2025 21:39:59 +0000
Message-ID: <454685.patch.605164470c96@nixpkgs.nixlore.dev>
In-Reply-To: <454685@nixpkgs.nixlore.dev>
References: <454685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454685/commits/605164470c96c07cff45b2c6dae4cf823c4c99f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puredata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/puredata/package.nix b/pkgs/by-name/pu/puredata/package.nix
index ed397e2a936f..4754ce1baa39 100644
--- a/pkgs/by-name/pu/puredata/package.nix
+++ b/pkgs/by-name/pu/puredata/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "puredata";
-  version = "0.55-2";
+  version = "0.56-1";
 
   src = fetchurl {
     url = "http://msp.ucsd.edu/Software/pd-${version}.src.tar.gz";
-    hash = "sha256-EIKX+NHdGQ346LtKSsNIeSrM9wT5ogUtk8uoybi7Wls=";
+    hash = "sha256-rhkQhivxsn8AlMZ1ST6QfboshcrlXml9/hIvdq3ofAw=";
   };
 
   patches = [
