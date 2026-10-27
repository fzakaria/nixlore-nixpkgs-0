From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ipu7-camera-bins: 20260629_1 -> 20260926_1900_40
Date: Tue, 27 Oct 2026 20:47:03 +0000
Message-ID: <579785.patch.4a2d32d301b0@nixpkgs.nixlore.dev>
In-Reply-To: <579785@nixpkgs.nixlore.dev>
References: <579785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579785/commits/4a2d32d301b04fe57423f1361628f13e7919f3b6
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipu7-camera-bins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipu7-camera-bins/package.nix b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
index 7652c2be96c4..ecd432e45a6a 100644
--- a/pkgs/by-name/ip/ipu7-camera-bins/package.nix
+++ b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipu7-camera-bins";
-  version = "20260629_1";
+  version = "20260926_1900_40";
 
   src = fetchFromGitHub {
     repo = "ipu7-camera-bins";
     owner = "intel";
     rev = finalAttrs.version;
-    hash = "sha256-LjiqxlQKDLArgK2puxlyTpLPtL6QN6P/xWO2asPTLig=";
+    hash = "sha256-P6VwFVHUIRq5jLG/RvxxJ1GT+HX4CkA6WCIR3bTeHkQ=";
   };
 
   __structuredAttrs = true;
