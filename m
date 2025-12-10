From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python312Packages.langchain-mongodb: 0.8.0 -> 0.9.0
Date: Wed, 10 Dec 2025 21:24:40 +0000
Message-ID: <469718.patch.cab625b6a550@nixpkgs.nixlore.dev>
In-Reply-To: <469718@nixpkgs.nixlore.dev>
References: <469718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469718/commits/cab625b6a5504798aa3b0c5f409b02dab2cfa55c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-mongodb/default.nix           | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index bf8e928a4ef9..ec1d410d2046 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -14,7 +14,9 @@
   lark,
   numpy,
   pymongo,
+  pymongo-search-utils,
 
+  # test
   freezegun,
   httpx,
   langchain-community,
@@ -33,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-mongodb";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
     tag = "libs/langchain-mongodb/v${version}";
-    hash = "sha256-TpEiTQe4nZEhb7yWdm73oKaHGr58Ej3cNeD1sP5pAxA=";
+    hash = "sha256-g2FEowzGvP7a/zx/qn8EUxj5s6j/miMlzkRJEE64G0k=";
   };
 
   sourceRoot = "${src.name}/libs/langchain-mongodb";
@@ -61,6 +63,7 @@ buildPythonPackage rec {
     langchain-text-splitters
     numpy
     pymongo
+    pymongo-search-utils
   ];
 
   nativeCheckInputs = [
