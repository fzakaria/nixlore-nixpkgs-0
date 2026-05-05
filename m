From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.boto3-stubs: 1.43.2 -> 1.43.3
Date: Tue, 05 May 2026 11:35:58 +0000
Message-ID: <516824.patch.68a27da8865c@nixpkgs.nixlore.dev>
In-Reply-To: <516824@nixpkgs.nixlore.dev>
References: <516824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516824/commits/68a27da8865c45d39b6b6e1a49a76fa6e50d575d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index d4e6c0be2e35..f8b6eed51dbc 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.2";
+  version = "1.43.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-DUZjbz52GpIHARSzmnaxVMXabFeUyJDhRAp/GRvx/y4=";
+    hash = "sha256-HBf7QAPI06wyQ4Xx16NmchQ26rO23Hg4I53qUxN7qd4=";
   };
 
   build-system = [ setuptools ];
