From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlmap: 1.10.11 -> 1.10.12
Date: Tue, 08 Dec 2026 08:28:37 +0000
Message-ID: <599119.patch.505e05e7c94e@nixpkgs.nixlore.dev>
In-Reply-To: <599119@nixpkgs.nixlore.dev>
References: <599119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599119/commits/505e05e7c94e57f0c6551df46f920aa239f5a9dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmap/default.nix b/pkgs/development/python-modules/sqlmap/default.nix
index c62bf3ef4d7d..09acb8073057 100644
--- a/pkgs/development/python-modules/sqlmap/default.nix
+++ b/pkgs/development/python-modules/sqlmap/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlmap";
-  version = "1.10.11";
+  version = "1.10.12";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ufTwmnx/wETDWbjfLEwSxWXshwSbfAfToXameSjfKH8=";
+    hash = "sha256-5az76in2w19MK1IL/KW2WZuweDylN1raQNqgcT77EZ8=";
   };
 
   postPatch = ''
