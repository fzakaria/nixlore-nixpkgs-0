From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyupgrade: 3.21.0 -> 3.21.1
Date: Sun, 09 Nov 2025 00:40:31 +0000
Message-ID: <459921.patch.e3d6e1b857a5@nixpkgs.nixlore.dev>
In-Reply-To: <459921@nixpkgs.nixlore.dev>
References: <459921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459921/commits/e3d6e1b857a5399f6e8c2b9eebd9acb8e376c746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyupgrade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
index a2965bb082d9..ba8440a8597b 100644
--- a/pkgs/development/python-modules/pyupgrade/default.nix
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pyupgrade";
-  version = "3.21.0";
+  version = "3.21.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = "pyupgrade";
     rev = "v${version}";
-    hash = "sha256-8nvA0uN+j9lkACcNohfthW9lKfI9GIxLEwtJ+3lCYV0=";
+    hash = "sha256-zbj1NvD74LawB1GIchLtWI/x4iHIHepxu2+5S74vPdo=";
   };
 
   propagatedBuildInputs = [ tokenize-rt ];
