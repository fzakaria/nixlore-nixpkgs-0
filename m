From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/65] python3Packages.aws-xray-sdk: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:22 +0000
Message-ID: <481065.patch.a76fcffb3842@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/a76fcffb3842c1d210fe30ac9939eb959d5f6b71
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aws-xray-sdk/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aws-xray-sdk/default.nix b/pkgs/development/python-modules/aws-xray-sdk/default.nix
index 266299989746..118e249ce4da 100644
--- a/pkgs/development/python-modules/aws-xray-sdk/default.nix
+++ b/pkgs/development/python-modules/aws-xray-sdk/default.nix
@@ -7,13 +7,11 @@
   django,
   fetchFromGitHub,
   httpx,
-  importlib-metadata,
   jsonpickle,
   pymysql,
   pytest-asyncio_0,
   pynamodb,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools,
   sqlalchemy,
@@ -40,8 +38,7 @@ buildPythonPackage rec {
     jsonpickle
     requests
     wrapt
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   nativeCheckInputs = [
     aiohttp
