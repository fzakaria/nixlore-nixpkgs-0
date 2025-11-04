From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.multimethod: 2.0 -> 2.0.2
Date: Tue, 04 Nov 2025 11:47:52 +0000
Message-ID: <458437.patch.67f26780c17e@nixpkgs.nixlore.dev>
In-Reply-To: <458437@nixpkgs.nixlore.dev>
References: <458437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458437/commits/67f26780c17eb151d772aea99b09dac892729db6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multimethod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multimethod/default.nix b/pkgs/development/python-modules/multimethod/default.nix
index e8f3d7fe965b..5f1fa004f08b 100644
--- a/pkgs/development/python-modules/multimethod/default.nix
+++ b/pkgs/development/python-modules/multimethod/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "multimethod";
-  version = "2.0";
+  version = "2.0.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "coady";
     repo = "multimethod";
     tag = "v${version}";
-    hash = "sha256-/91re2K+nVKULJOjDoimpOukQlLlsMS9blkVQWit2eI=";
+    hash = "sha256-0En3NdLLmS/4bw0I3z9xxKa85tECi1rjmpZyxYuZk3w=";
   };
 
   nativeBuildInputs = [ setuptools ];
