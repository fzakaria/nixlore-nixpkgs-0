From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.boto3-stubs: 1.44.15 -> 1.44.16
Date: Wed, 02 Dec 2026 07:59:06 +0000
Message-ID: <596471.patch.8588394ab7d3@nixpkgs.nixlore.dev>
In-Reply-To: <596471@nixpkgs.nixlore.dev>
References: <596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596471/commits/8588394ab7d3707f80b8e6f098f3867e708a10aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 4e661c4c3809..a6e4c5015a65 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.15";
+  version = "1.44.16";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-Ue+1WzvrBgrMJqxtkdL8CNetyfVQsn0wniO5QUjApao=";
+    hash = "sha256-AQrmLBKChZcQf7u2wL+upfBwquriBsjidz8rm/vND5k=";
   };
 
   build-system = [ setuptools ];
