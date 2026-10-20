From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netapp-ontap: fix dependencies
Date: Tue, 20 Oct 2026 22:10:05 +0000
Message-ID: <576567.patch.cae8823773d6@nixpkgs.nixlore.dev>
In-Reply-To: <576567@nixpkgs.nixlore.dev>
References: <576567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576567/commits/cae8823773d6036b46d542d2e83a78edee7152d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netapp-ontap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/netapp-ontap/default.nix b/pkgs/development/python-modules/netapp-ontap/default.nix
index aa520951cefd..64754b655f40 100644
--- a/pkgs/development/python-modules/netapp-ontap/default.nix
+++ b/pkgs/development/python-modules/netapp-ontap/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  apipkg,
   marshmallow,
   requests,
   requests-toolbelt,
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    apipkg
     marshmallow
     requests
     requests-toolbelt
