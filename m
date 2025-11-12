From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyupgrade: 3.21.0 -> 3.21.2
Date: Wed, 12 Nov 2025 15:55:58 +0000
Message-ID: <460973.patch.94c13cdba6d4@nixpkgs.nixlore.dev>
In-Reply-To: <460973@nixpkgs.nixlore.dev>
References: <460973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460973/commits/94c13cdba6d4306fc782bf3732b8851968f55373
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyupgrade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
index a2965bb082d9..88660f973221 100644
--- a/pkgs/development/python-modules/pyupgrade/default.nix
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pyupgrade";
-  version = "3.21.0";
+  version = "3.21.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = "pyupgrade";
     rev = "v${version}";
-    hash = "sha256-8nvA0uN+j9lkACcNohfthW9lKfI9GIxLEwtJ+3lCYV0=";
+    hash = "sha256-u4iudzPhVuAOS9cL3z6FCVpWKJZHg7UGpe9aHnN7Byc=";
   };
 
   propagatedBuildInputs = [ tokenize-rt ];
