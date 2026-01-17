From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/65] python3Packages.ormar: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:52 +0000
Message-ID: <481065.patch.553a70e6e25c@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/553a70e6e25ced5690317e0852d7b5599827e738
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ormar/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
index 9e0ff13a17f7..291bc5fd2ff8 100644
--- a/pkgs/development/python-modules/ormar/default.nix
+++ b/pkgs/development/python-modules/ormar/default.nix
@@ -10,7 +10,6 @@
   fastapi,
   fetchFromGitHub,
   httpx,
-  importlib-metadata,
   mysqlclient,
   nest-asyncio,
   orjson,
@@ -20,9 +19,7 @@
   pymysql,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   sqlalchemy,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -53,10 +50,6 @@ buildPythonPackage rec {
     pydantic
     sqlalchemy
     psycopg2
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [
-    typing-extensions
-    importlib-metadata
   ];
 
   optional-dependencies = {
