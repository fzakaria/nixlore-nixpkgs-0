From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-tag-expressions: 10.0.0 -> 11.0.0
Date: Fri, 24 Jul 2026 08:54:33 +0000
Message-ID: <545157.patch.c6aab081a8b8@nixpkgs.nixlore.dev>
In-Reply-To: <545157@nixpkgs.nixlore.dev>
References: <545157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545157/commits/c6aab081a8b8d8e1ce1b7d3e897f81db0c7d4e02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cucumber-tag-expressions/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
index cc74c9fe0bbd..18251a275df4 100644
--- a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cucumber-tag-expressions";
-  version = "10.0.0";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "tag-expressions";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GXgFACoes5g8E+I24tYuI3KVzFhZaFB3Gr4TJXKBpQs=";
+    hash = "sha256-DAdA/N7Xlji2Yuxn3Q7ujEVp1R40hYIpW+xW/xiKisE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
