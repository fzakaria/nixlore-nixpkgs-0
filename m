From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncplay-nogui: 1.7.4 -> 1.7.5
Date: Thu, 19 Feb 2026 23:53:38 +0000
Message-ID: <492304.patch.3e6877085bc5@nixpkgs.nixlore.dev>
In-Reply-To: <492304@nixpkgs.nixlore.dev>
References: <492304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492304/commits/3e6877085bc561f33faf5c5e360e940deb3de7a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncplay/package.nix b/pkgs/by-name/sy/syncplay/package.nix
index a876bb6ec746..84cede3607ff 100644
--- a/pkgs/by-name/sy/syncplay/package.nix
+++ b/pkgs/by-name/sy/syncplay/package.nix
@@ -9,7 +9,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "syncplay";
-  version = "1.7.4";
+  version = "1.7.5";
 
   pyproject = false;
 
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Syncplay";
     repo = "syncplay";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-23OTj+KUmYtrhzIS4A9Gq/tClOLwaeo50+Fcm1tn47M=";
+    sha256 = "sha256-qNkucK7+OuNmTGLuTn4hXxKjMq3WpT4CvGRXoQ2+1Oc=";
   };
 
   patches = [
