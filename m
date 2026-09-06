From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydle: 1.1.0 -> 1.2.0
Date: Sun, 06 Sep 2026 04:41:20 +0000
Message-ID: <560416.patch.847eae0a9141@nixpkgs.nixlore.dev>
In-Reply-To: <560416@nixpkgs.nixlore.dev>
References: <560416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560416/commits/847eae0a9141fa9f76cc1984bacf22ad24a4d69c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydle/default.nix b/pkgs/development/python-modules/pydle/default.nix
index da06f1deb953..283c84cf83ad 100644
--- a/pkgs/development/python-modules/pydle/default.nix
+++ b/pkgs/development/python-modules/pydle/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "pydle";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
   src = fetchFromCodeberg {
     owner = "shiz";
     repo = "pydle";
     tag = "v${version}";
-    hash = "sha256-LxlE0JVKgwDcPB7QuKkmfBWG33pDzG0F9qaL88xF8r4=";
+    hash = "sha256-460oY68PSmmgXq4bLOr8SB9RiMy3wc5EwEV7s5AKePY=";
   };
 
   build-system = [ poetry-core ];
