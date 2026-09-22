From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-python: 0.2.11 -> 0.4.0
Date: Tue, 22 Sep 2026 05:03:32 +0000
Message-ID: <565726.patch.055b6fafbcd8@nixpkgs.nixlore.dev>
In-Reply-To: <565726@nixpkgs.nixlore.dev>
References: <565726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565726/commits/055b6fafbcd8ac145be39454d82eb398a6d3a37d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-python/default.nix b/pkgs/development/python-modules/onvif-python/default.nix
index 116b2da2662e..a99ae592e840 100644
--- a/pkgs/development/python-modules/onvif-python/default.nix
+++ b/pkgs/development/python-modules/onvif-python/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-python";
-  version = "0.2.11";
+  version = "0.4.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "nirsimetri";
     repo = "onvif-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AYaUbzfYH28vOzbR2bwiHz3NySPxiH+JvmA9/ajuZMw=";
+    hash = "sha256-DLjiu6/o3iBcQjKlSAgDjd4FYfz2A3yDYZ84j8kMyzM=";
   };
 
   build-system = [ setuptools ];
