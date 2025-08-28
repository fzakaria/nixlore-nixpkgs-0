From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-datastruct: 1.1.0 -> 2.0.0
Date: Thu, 28 Aug 2025 07:45:56 +0000
Message-ID: <437824.patch.c6cadf5fd90b@nixpkgs.nixlore.dev>
In-Reply-To: <437824@nixpkgs.nixlore.dev>
References: <437824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437824/commits/c6cadf5fd90bdf75dd3e9fa3c02393075ce44a3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-datastruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-datastruct/default.nix b/pkgs/development/python-modules/py-datastruct/default.nix
index e735eacb5a56..4658e6550b09 100644
--- a/pkgs/development/python-modules/py-datastruct/default.nix
+++ b/pkgs/development/python-modules/py-datastruct/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "py-datastruct";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kuba2k2";
     repo = "datastruct";
     tag = "v${version}";
-    hash = "sha256-KEIvibGnQnIDMpmodWN2Az/ypc37ZyGvgVPC7voFmlA=";
+    hash = "sha256-oGgvEYfDVxSTrq5ymWyZx6WiTKsofNzQqUr6YBtfV2I=";
   };
 
   build-system = [ poetry-core ];
