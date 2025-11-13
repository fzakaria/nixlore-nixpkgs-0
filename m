From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coloraide: 5.1 -> 6.0
Date: Thu, 13 Nov 2025 06:02:24 +0000
Message-ID: <461158.patch.f72cad46a473@nixpkgs.nixlore.dev>
In-Reply-To: <461158@nixpkgs.nixlore.dev>
References: <461158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461158/commits/f72cad46a47357a4650640e85bad1a233de6cadb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coloraide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
index bba8d188d903..ef4e8808dd5e 100644
--- a/pkgs/development/python-modules/coloraide/default.nix
+++ b/pkgs/development/python-modules/coloraide/default.nix
@@ -7,7 +7,7 @@
 }:
 let
   pname = "coloraide";
-  version = "5.1";
+  version = "6.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -15,7 +15,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DfBmpjbb2EgZgfrEkCQNPtkGtANDx8AXErPfVC8rJ1A=";
+    hash = "sha256-0ybosmdDtGNpRv3t2QGUrGGJwEtpoPPIVO6bkbvHgq4=";
   };
 
   build-system = [
