From: "Illia Bobyr" <illia.bobyr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audible-cli: 0.3.2 -> 0.3.3
Date: Sat, 10 Jan 2026 02:29:39 +0000
Message-ID: <478609.patch.4e4086caac8b@nixpkgs.nixlore.dev>
In-Reply-To: <478609@nixpkgs.nixlore.dev>
References: <478609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478609/commits/4e4086caac8b90e350f61419789218ae094f0c7c
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audible-cli/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index 94bb8c33473b..28cb12a48c35 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -9,20 +9,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "audible-cli";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkb79";
     repo = "audible-cli";
     tag = "v${version}";
-    hash = "sha256-DGOOMjP6dxIwbIhzRKf0+oy/2Cs+00tpwHkcmrukatw=";
+    hash = "sha256-ckI6nZUggIMvjJtN1zWXvTlVdiog0uJy6YR110A+JxM=";
   };
 
   nativeBuildInputs =
     with python3Packages;
     [
-      setuptools
+      hatchling
     ]
     ++ [
       addBinToPathHook
@@ -37,7 +37,6 @@ python3Packages.buildPythonApplication rec {
     packaging
     pillow
     questionary
-    setuptools
     tabulate
     toml
     tqdm
