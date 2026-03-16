From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pglast: 7.11 -> 7.13
Date: Mon, 16 Mar 2026 15:22:21 +0000
Message-ID: <500427.patch.0142ccc98797@nixpkgs.nixlore.dev>
In-Reply-To: <500427@nixpkgs.nixlore.dev>
References: <500427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500427/commits/0142ccc9879794c11d232ea263000e8fe3fad488
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pglast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pglast/default.nix b/pkgs/development/python-modules/pglast/default.nix
index d1048ca94524..86c292f293e8 100644
--- a/pkgs/development/python-modules/pglast/default.nix
+++ b/pkgs/development/python-modules/pglast/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pglast";
-  version = "7.11";
+  version = "7.13";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     repo = "pglast";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-b8NrgfPhneERu3kXrrLmhGUSmcnz44SUuv3tBvZ55rE=";
+    hash = "sha256-q5QiP8UPQQnG2Ehgj9hngXnhCKvZyCy8mKA0rzWM7EY=";
   };
 
   postPatch = ''
