From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hooky: 1.0.5 -> 1.0.6
Date: Fri, 18 Sep 2026 07:41:06 +0000
Message-ID: <564470.patch.50453d4b3345@nixpkgs.nixlore.dev>
In-Reply-To: <564470@nixpkgs.nixlore.dev>
References: <564470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564470/commits/50453d4b3345fa462afea99a55c07606826fe300
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 8af897526a4b..ccf0a4e0d0bc 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -11,13 +11,13 @@ in
 
 haskellPackages.mkDerivation {
   pname = "hooky";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "brandonchinn178";
     repo = "hooky";
-    rev = "ff70af91b46fb3ecadd9f8444907ae67b3b69306";
-    hash = "sha256-Nuc4j17Ra1/6Tg01gaep8Z6TDOTowG3YLb0ZRZOuIaE=";
+    rev = "463904d439f7aa10c8f9a8aad1719df412166007";
+    hash = "sha256-g+33B9KPKQDSoBvMpRfL1MoiE1kMml2dw/Z1GwPfyd0=";
   };
 
   isLibrary = true;
