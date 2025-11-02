From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite3-to-mysql: 2.5.1 -> 2.5.3
Date: Sun, 02 Nov 2025 06:51:07 +0000
Message-ID: <457722.patch.9b9ed7dad085@nixpkgs.nixlore.dev>
In-Reply-To: <457722@nixpkgs.nixlore.dev>
References: <457722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457722/commits/9b9ed7dad0852243b995eede4b70433e933d5cf7
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index 4c31b496d7ff..380b3b3573e1 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sqlite3-to-mysql";
-  version = "2.5.1";
+  version = "2.5.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "techouse";
     repo = "sqlite3-to-mysql";
     tag = "v${version}";
-    hash = "sha256-2SoLiqOLuGcB4IV2CPud+mjc5s8mqobD72kkx0WCwVU=";
+    hash = "sha256-+J2Kat+t8BUFM7ORpnzQDsmEhVlg0uz6J7di8TgSRk0=";
   };
 
   build-system = with python3Packages; [
@@ -41,6 +41,7 @@ python3Packages.buildPythonApplication rec {
       packaging
       mysql80
       python-dateutil
+      sqlglot
     ]
     ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
