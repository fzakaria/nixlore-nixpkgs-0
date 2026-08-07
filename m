From: "Flickmin" <me@flckmn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djlint: 1.43.1 -> 1.44.2 https://github.com/djlint/djLint/releases/tag/v1.44.2 This also adds a previously missing python dependency
Date: Fri, 07 Aug 2026 17:17:06 +0000
Message-ID: <550246.patch.3708aa592328@nixpkgs.nixlore.dev>
In-Reply-To: <550246@nixpkgs.nixlore.dev>
References: <550246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550246/commits/3708aa592328dc295f45e69bea518f154d596fe7
X-GitHub-Login: Flickmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djlint/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dj/djlint/package.nix b/pkgs/by-name/dj/djlint/package.nix
index 0ed3569704ba..36d9d05a202e 100644
--- a/pkgs/by-name/dj/djlint/package.nix
+++ b/pkgs/by-name/dj/djlint/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "djlint";
-  version = "1.43.1";
+  version = "1.44.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "djlint";
     repo = "djlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pw6EIlRJsHK5B1+WD59HzU2Fi6VzPmFXBauypqUwD+I=";
+    hash = "sha256-PnTGd5/O66Yq/nP8IYUpSKiBr3ImJaL8XVUv3E/JLY8=";
   };
 
   build-system = with python3.pkgs; [
@@ -34,6 +34,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pyyaml
     regex
     tomli
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "djlint" ];
