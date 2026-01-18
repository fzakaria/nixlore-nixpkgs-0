From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/43] python3Packages.scancode-toolkit: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:15 +0000
Message-ID: <481332.patch.236437fae52b@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/236437fae52be62527b5608233f35c0c716e0a53
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scancode-toolkit/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index d0aa69df593f..bfde86cd69ab 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -45,7 +45,6 @@
   pygments,
   pymaven-patch,
   pytestCheckHook,
-  pythonOlder,
   requests,
   saneyaml,
   setuptools,
@@ -57,7 +56,6 @@
   urlpy,
   writableTmpDirAsHomeHook,
   xmltodict,
-  zipp,
 }:
 
 buildPythonPackage rec {
@@ -126,8 +124,7 @@ buildPythonPackage rec {
     typecode-libmagic
     urlpy
     xmltodict
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ zipp ];
+  ];
 
   nativeBuildInputs = [
     writableTmpDirAsHomeHook
