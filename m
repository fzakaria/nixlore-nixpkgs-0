From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swift: 2.38.2 -> 2.38.3
Date: Wed, 28 Oct 2026 14:56:24 +0000
Message-ID: <580085.patch.f0d4ca69ecd7@nixpkgs.nixlore.dev>
In-Reply-To: <580085@nixpkgs.nixlore.dev>
References: <580085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580085/commits/f0d4ca69ecd7639ce369bf6f7dbcdf9ba5f59857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swift/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index 878d86342bfd..e7232823d722 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -24,12 +24,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swift";
-  version = "2.38.2";
+  version = "2.38.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-DX1qmFYv127uUfKjUgBWVrf6mGQ8BB833xn+EUR9p0Q=";
+    hash = "sha256-Vhsvisxc6DSgorrCAOjM2HhMtcSp43MYgdLmbexLYAY=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
