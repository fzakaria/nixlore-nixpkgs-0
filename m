From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/65] python3Packages.aiosmtpd: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:17 +0000
Message-ID: <481065.patch.859ff1335ee7@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/859ff1335ee766503b50b5a60e9bcbd54ae44c5e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmtpd/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmtpd/default.nix b/pkgs/development/python-modules/aiosmtpd/default.nix
index 64f60ba0fcd0..9b7b0254bb5d 100644
--- a/pkgs/development/python-modules/aiosmtpd/default.nix
+++ b/pkgs/development/python-modules/aiosmtpd/default.nix
@@ -8,7 +8,6 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  typing-extensions,
 
   # for passthru.tests
   django,
@@ -32,8 +31,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     atpublic
     attrs
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   nativeCheckInputs = [
     pytest-mock
