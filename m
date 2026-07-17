From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certomancer: 0.14.0 -> 0.16.0
Date: Fri, 17 Jul 2026 07:54:42 +0000
Message-ID: <542847.patch.d2efad85cff4@nixpkgs.nixlore.dev>
In-Reply-To: <542847@nixpkgs.nixlore.dev>
References: <542847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542847/commits/d2efad85cff4ed8741e37e655cad1ea419efe16f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certomancer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certomancer/default.nix b/pkgs/development/python-modules/certomancer/default.nix
index 1a0d61e8f6c2..488a10fbf731 100644
--- a/pkgs/development/python-modules/certomancer/default.nix
+++ b/pkgs/development/python-modules/certomancer/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "certomancer";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "certomancer";
     tag = "v${version}";
-    hash = "sha256-rsugn1g8iYESrC+IUSbxCAbwnKXWG+ubbUj9QdZB+Ow=";
+    hash = "sha256-vWOpxPxVBkikpyiKRi0qQCNJLC1iIZD/gzvCUhpyeMU=";
   };
 
   build-system = [
