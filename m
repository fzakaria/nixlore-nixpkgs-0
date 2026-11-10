From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlcipher3: 0.6.4 -> 0.6.5
Date: Tue, 10 Nov 2026 18:21:25 +0000
Message-ID: <586312.patch.7e4c102c8783@nixpkgs.nixlore.dev>
In-Reply-To: <586312@nixpkgs.nixlore.dev>
References: <586312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586312/commits/7e4c102c8783d6fe06c4b9f8fabb72142189adbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlcipher3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
index fba9fc3711f1..f0dd309bbe45 100644
--- a/pkgs/development/python-modules/sqlcipher3/default.nix
+++ b/pkgs/development/python-modules/sqlcipher3/default.nix
@@ -8,7 +8,7 @@
 }:
 let
   pname = "sqlcipher3";
-  version = "0.6.4";
+  version = "0.6.5";
 in
 buildPythonPackage {
   inherit pname version;
@@ -16,7 +16,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-sCo+38VUyRl9Y6tMOKMPdoLuxlsQ5b4skoWg1v+3opo=";
+    hash = "sha256-Nop38byPaluIp7B3S89oHcgSdRGUhyejWSI2Ke/Z1jQ=";
   };
 
   postPatch = ''
