From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minc_widgets: fix version, modernize
Date: Sat, 26 Sep 2026 22:41:16 +0000
Message-ID: <567262.patch.9404b59d8431@nixpkgs.nixlore.dev>
In-Reply-To: <567262@nixpkgs.nixlore.dev>
References: <567262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567262/commits/9404b59d8431648ba32041c0d190255657c7645e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minc_widgets/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minc_widgets/package.nix b/pkgs/by-name/mi/minc_widgets/package.nix
index 7cfeb7437535..efabe6092791 100644
--- a/pkgs/by-name/mi/minc_widgets/package.nix
+++ b/pkgs/by-name/mi/minc_widgets/package.nix
@@ -14,13 +14,16 @@
 
 stdenv.mkDerivation {
   pname = "minc-widgets";
-  version = "unstable-2016-04-20";
+  version = "1.0.0-unstable-2016-04-20";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = "minc-widgets";
     rev = "f08b643894c81a1a2e0fbfe595a17a42ba8906db";
-    sha256 = "1b9g6lf37wpp211ikaji4rf74rl9xcmrlyqcw1zq3z12ji9y33bm";
+    hash = "sha256-dY3hU5Qi/IF/4Ax7mivriWZyXCZRqhlDEPfyMxw1L60=";
   };
 
   patches = [
