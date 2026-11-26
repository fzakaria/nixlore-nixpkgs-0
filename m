From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peakrdl-cheader: 1.1.0 -> 1.2.0
Date: Thu, 26 Nov 2026 15:05:45 +0000
Message-ID: <593677.patch.dab4d0b7c639@nixpkgs.nixlore.dev>
In-Reply-To: <593677@nixpkgs.nixlore.dev>
References: <593677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593677/commits/dab4d0b7c639780f6807d401016193590c613962
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-cheader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
index c7e605089f63..1257efdfeea9 100644
--- a/pkgs/development/python-modules/peakrdl-cheader/default.nix
+++ b/pkgs/development/python-modules/peakrdl-cheader/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "peakrdl-cheader";
-  version = "1.1.0";
+  version = "1.2.0";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SystemRDL";
     repo = "PeakRDL-cheader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IPGNauPA9y1HNEbk3eEOog17++/gSJt+185i+DFb54U=";
+    hash = "sha256-rqSR9/SdMUfp8jXrTlXPiZxOtQ/ZIVEX+asRJnmKNBA=";
   };
 
   build-system = [
