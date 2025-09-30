From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvdb: 12.1.0 -> 13.2.0
Date: Tue, 30 Sep 2025 16:37:23 +0000
Message-ID: <447527.patch.55079fe03f73@nixpkgs.nixlore.dev>
In-Reply-To: <447527@nixpkgs.nixlore.dev>
References: <447527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447527/commits/55079fe03f73b0e9b4b39ff8a65901028ea230b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvdb/package.nix b/pkgs/by-name/op/openvdb/package.nix
index 833b7987339d..65ef1eefb6f7 100644
--- a/pkgs/by-name/op/openvdb/package.nix
+++ b/pkgs/by-name/op/openvdb/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvdb";
-  version = "12.1.0";
+  version = "13.2.0";
 
   outputs = [
     "out"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AcademySoftwareFoundation";
     repo = "openvdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-28vrIlruPl1tvw2JhjIAARtord45hqCqnA9UNnu4Z70=";
+    hash = "sha256-4rB4Vl8DYJCIJggezXFZAYaEW5ci4PkAqnyQ8o1g0cY=";
   };
 
   nativeBuildInputs = [ cmake ];
