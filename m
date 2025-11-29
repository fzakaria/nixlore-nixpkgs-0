From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sql: 1.6.0 -> 1.7.0
Date: Sat, 29 Nov 2025 17:04:43 +0000
Message-ID: <466316.patch.d0ff129dc4b9@nixpkgs.nixlore.dev>
In-Reply-To: <466316@nixpkgs.nixlore.dev>
References: <466316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466316/commits/d0ff129dc4b93f7f388f02cd3e6a63225ba9ed6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sql/default.nix b/pkgs/development/python-modules/python-sql/default.nix
index f42a3cf0d79c..b5ca28b174d3 100644
--- a/pkgs/development/python-modules/python-sql/default.nix
+++ b/pkgs/development/python-modules/python-sql/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "python-sql";
-  version = "1.6.0";
+  version = "1.7.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "python_sql";
     inherit version;
-    hash = "sha256-WzShJOitdMU6zZckhoS1v7tFODiPZnZmKYGjJxg+w2w=";
+    hash = "sha256-fpYLlCe5xhoi7EFc1kwm/KjedWYSv6aw58nqKq/G0SY=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
