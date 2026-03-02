From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.cut-cross-entropy: 25.7.2 -> 25.9.3
Date: Mon, 02 Mar 2026 20:55:02 +0000
Message-ID: <495958.patch.f860dfcde3c8@nixpkgs.nixlore.dev>
In-Reply-To: <495958@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958/commits/f860dfcde3c80bcbdec6bf3cdb319f4bb2c7f9e8
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cut-cross-entropy/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index 6b7ecf81b715..8836cee9ce2d 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage {
   pname = "cut-cross-entropy";
-  version = "25.7.2";
+  version = "25.9.3";
   pyproject = true;
 
   # The `ml-cross-entropy` Pypi comes from a third-party.
@@ -32,8 +32,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "apple";
     repo = "ml-cross-entropy";
-    rev = "b19a424ed30a05b8261cfa84d83b2601a9454c67"; # no tags
-    hash = "sha256-AwUqKiI7XjEOZ7ofjQCOsqvxHyTFD4RZ70odPyxxntc=";
+    rev = "b7a02791b234e187b524fb1dba6a812d521b203a"; # no tags
+    hash = "sha256-CXcc/QzzFTbVU7+8hp+6RhQ0js0y7lYzI25NaHoX7wc=";
   };
 
   build-system = [
