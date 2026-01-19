From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/47] python3Packages.marshmallow-dataclass: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:27 +0000
Message-ID: <481668.patch.685de1197426@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/685de11974267bd593dfe8a28b065d2154029a07
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marshmallow-dataclass/default.nix         | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow-dataclass/default.nix b/pkgs/development/python-modules/marshmallow-dataclass/default.nix
index 41dfa037a406..8a725de16474 100644
--- a/pkgs/development/python-modules/marshmallow-dataclass/default.nix
+++ b/pkgs/development/python-modules/marshmallow-dataclass/default.nix
@@ -5,10 +5,8 @@
   marshmallow,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   setuptools,
   typeguard,
-  typing-extensions,
   typing-inspect,
 }:
 
@@ -29,8 +27,7 @@ buildPythonPackage rec {
   dependencies = [
     marshmallow
     typing-inspect
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
