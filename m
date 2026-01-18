From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] python3Packages.guessit: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:59 +0000
Message-ID: <481332.patch.2831b3418758@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/2831b3418758f20a653d39baae3f35972c626755
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guessit/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/guessit/default.nix b/pkgs/development/python-modules/guessit/default.nix
index a906e9da95f4..06f40858636b 100644
--- a/pkgs/development/python-modules/guessit/default.nix
+++ b/pkgs/development/python-modules/guessit/default.nix
@@ -5,8 +5,6 @@
   python-dateutil,
   babelfish,
   rebulk,
-  pythonOlder,
-  importlib-resources,
   py,
   pytestCheckHook,
   pytest-mock,
@@ -28,8 +26,7 @@ buildPythonPackage rec {
     rebulk
     babelfish
     python-dateutil
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  ];
 
   nativeCheckInputs = [
     py
