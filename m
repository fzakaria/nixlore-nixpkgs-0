From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.forbiddenfruit: 0.1.4 -> 0.1.5
Date: Tue, 17 Nov 2026 09:42:07 +0000
Message-ID: <589427.patch.998916aad429@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/998916aad429d922d93f11c3f990fe33659dc4ce
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/clarete/forbiddenfruit/releases/tag/0.1.5
---
 pkgs/development/python-modules/forbiddenfruit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/forbiddenfruit/default.nix b/pkgs/development/python-modules/forbiddenfruit/default.nix
index 3082bf55e5ab..8b622556604b 100644
--- a/pkgs/development/python-modules/forbiddenfruit/default.nix
+++ b/pkgs/development/python-modules/forbiddenfruit/default.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.1.4";
+  version = "0.1.5";
   pname = "forbiddenfruit";
   pyproject = true;
 
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "clarete";
     repo = "forbiddenfruit";
     tag = version;
-    hash = "sha256-yHIZsVn2UVmWeBNIzWDE6AOwAXZilPqXo+bVtXqGkJk=";
+    hash = "sha256-0BXdtu66vWaJkFAAzN4AR0DaTSGaa1zfwHOYIYFNEr8=";
   };
 
   build-system = [ setuptools ];
