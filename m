From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python3Packages.boto3-stubs: 1.44.2 -> 1.44.3
Date: Sat, 14 Nov 2026 08:57:13 +0000
Message-ID: <588027.patch.f1abd92cd5d1@nixpkgs.nixlore.dev>
In-Reply-To: <588027@nixpkgs.nixlore.dev>
References: <588027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588027/commits/f1abd92cd5d1de80b5e29e36b845bab0902ad73b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 2e55aa296ddb..0658cc0125f5 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.2";
+  version = "1.44.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-+Ph7sSUl7IIiEdXvof7RfZURY3fuupRA2zjWitowFZ0=";
+    hash = "sha256-rO9hURKtF8kFcOfSZdYNK/Of6xz5SLZq2CPsPphscIY=";
   };
 
   build-system = [ setuptools ];
