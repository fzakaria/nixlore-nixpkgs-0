From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colorful: 0.5.7 -> 0.5.8
Date: Sun, 02 Nov 2025 04:28:45 +0000
Message-ID: <457711.patch.c2216c762100@nixpkgs.nixlore.dev>
In-Reply-To: <457711@nixpkgs.nixlore.dev>
References: <457711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457711/commits/c2216c7621002b92758ccd7f3410529c44f9a2f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorful/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colorful/default.nix b/pkgs/development/python-modules/colorful/default.nix
index 41b7b6f3e0a7..fb001d09770b 100644
--- a/pkgs/development/python-modules/colorful/default.nix
+++ b/pkgs/development/python-modules/colorful/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "colorful";
-  version = "0.5.7";
+  version = "0.5.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "timofurrer";
     repo = "colorful";
     tag = "v${version}";
-    hash = "sha256-iJ63Txn8wbZFlBrplTiHfkMfrCZfXxqlPRQgaMrwHCo=";
+    hash = "sha256-nztVTfBimRDXwPYk3LNMZKa1ItbgqM2ukgZs8hI8TwE=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
