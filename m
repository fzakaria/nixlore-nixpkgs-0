From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.daqp: 0.7.2 -> 0.8.3
Date: Wed, 25 Mar 2026 13:31:39 +0000
Message-ID: <503374.patch.b599e9d73be8@nixpkgs.nixlore.dev>
In-Reply-To: <503374@nixpkgs.nixlore.dev>
References: <503374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503374/commits/b599e9d73be8ed7522fa78cddd2b51a5d124fdf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index 76d5f5876a37..9d0ec11447f0 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage rec {
   pname = "daqp";
-  version = "0.7.2";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${version}";
-    hash = "sha256-I+ObnFAAhRoYtPEDXGP6BI+Zk9CH5yU27JJ+tWbcACQ=";
+    hash = "sha256-bjHu3hXMuqi4rzN2KnOnfKUWvdsoWZgB/13+Yac4Mw8=";
   };
 
   sourceRoot = "${src.name}/interfaces/daqp-python";
