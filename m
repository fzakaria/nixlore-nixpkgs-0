From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gattlib: remove unused `glibc` native build input
Date: Tue, 27 Jan 2026 22:31:19 +0000
Message-ID: <484556.patch.2567a9d38708@nixpkgs.nixlore.dev>
In-Reply-To: <484556@nixpkgs.nixlore.dev>
References: <484556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484556/commits/2567a9d3870823bc5d710785ee70387af9be8626
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gattlib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/gattlib/default.nix b/pkgs/development/python-modules/gattlib/default.nix
index 82aa2b4e3df8..e9bf36c3d599 100644
--- a/pkgs/development/python-modules/gattlib/default.nix
+++ b/pkgs/development/python-modules/gattlib/default.nix
@@ -7,7 +7,6 @@
 
   # build
   pkg-config,
-  glibc,
   python,
   setuptools,
   bluez,
@@ -46,7 +45,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    glibc
   ];
 
   buildInputs = [
