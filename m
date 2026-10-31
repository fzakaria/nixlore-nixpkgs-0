From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.boto3-stubs: 1.43.122 -> 1.43.123
Date: Sat, 31 Oct 2026 10:56:54 +0000
Message-ID: <581347.patch.ce51ad904328@nixpkgs.nixlore.dev>
In-Reply-To: <581347@nixpkgs.nixlore.dev>
References: <581347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581347/commits/ce51ad90432873d63241c5eb3353a28817c737f3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index e77b9d46b6f4..4f3a5a5773c8 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.122";
+  version = "1.43.123";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-mEzHkUle9JMErRLwRhJV+bIaQnWdVmI7IIajl5InM30=";
+    hash = "sha256-fgVl7yxSnEylafUbqtKvMGyOuj3bWBSo/8qMn7B8djo=";
   };
 
   build-system = [ setuptools ];
