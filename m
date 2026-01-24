From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nixpkgs-updaters-library: 3.0.0 -> 3.1.1
Date: Sat, 24 Jan 2026 20:35:38 +0000
Message-ID: <483456.patch.89030327d324@nixpkgs.nixlore.dev>
In-Reply-To: <483456@nixpkgs.nixlore.dev>
References: <483456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483456/commits/89030327d324c859284cbaf7d07feacedf21f1cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nixpkgs-updaters-library/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
index fead292d58e0..e86a36b9aa61 100644
--- a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
+++ b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
@@ -30,7 +30,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "nixpkgs-updaters-library";
-  version = "3.0.0";
+  version = "3.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     owner = "PerchunPak";
     repo = "nixpkgs-updaters-library";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0N88valEw+QElMjy84TBKGuqqh9anKhHdW0jQfQ4qd4=";
+    hash = "sha256-y6EVoxu/3aBRce2bQsnlt/faZY17b8Rr4hd7wsTPnjE=";
   };
 
   postPatch = ''
