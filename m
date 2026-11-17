From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python3Packages.boto3-stubs: 1.44.3 -> 1.44.4
Date: Tue, 17 Nov 2026 08:47:09 +0000
Message-ID: <589403.patch.1fe7668e8d17@nixpkgs.nixlore.dev>
In-Reply-To: <589403@nixpkgs.nixlore.dev>
References: <589403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589403/commits/1fe7668e8d176cb6de6b38d2db76e2c78f1b910e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 0658cc0125f5..b33393db3bce 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.3";
+  version = "1.44.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-rO9hURKtF8kFcOfSZdYNK/Of6xz5SLZq2CPsPphscIY=";
+    hash = "sha256-ICmRBszJezvQextkFWVHN3YxD/tKMltSbbdoK1BQ944=";
   };
 
   build-system = [ setuptools ];
