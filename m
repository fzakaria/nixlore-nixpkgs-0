From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rawpy: 0.27.1 -> 0.28.0
Date: Fri, 06 Nov 2026 22:57:01 +0000
Message-ID: <584192.patch.7a80739cacae@nixpkgs.nixlore.dev>
In-Reply-To: <584192@nixpkgs.nixlore.dev>
References: <584192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584192/commits/7a80739cacae03d1ab3ff5f41817e7cc2c662194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rawpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
index ea694eb93ccf..1a0fd9684175 100644
--- a/pkgs/development/python-modules/rawpy/default.nix
+++ b/pkgs/development/python-modules/rawpy/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rawpy";
-  version = "0.27.1";
+  version = "0.28.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "letmaik";
     repo = "rawpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wEs9IUyG4oQP0OhVPi7+YRR6LmcHHALQOKdoF1d9YNM=";
+    hash = "sha256-zmI5MPMg5rcQK0LCX1TqO1J78R8PXTSRMxM+SksNvJI=";
   };
 
   # cmake is only needed to build libraw when `RAWPY_USE_SYSTEM_LIBRAW` is disabled
