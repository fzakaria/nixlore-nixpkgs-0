From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wordcloud: 1.9.5 -> 1.9.6
Date: Sun, 25 Jan 2026 17:22:38 +0000
Message-ID: <483697.patch.5fadf71fc202@nixpkgs.nixlore.dev>
In-Reply-To: <483697@nixpkgs.nixlore.dev>
References: <483697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483697/commits/5fadf71fc202c871292a71fd5a007fa31b78570d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wordcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
index 16277650665e..55b15e4efa6c 100644
--- a/pkgs/development/python-modules/wordcloud/default.nix
+++ b/pkgs/development/python-modules/wordcloud/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "wordcloud";
-  version = "1.9.5";
+  version = "1.9.6";
 
   pyproject = true;
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-asfBN48ohtfoSWAKMG/r1B0NRrFc6HbWZaPlSfVAOws=";
+    hash = "sha256-3xfEaP+QO9CrpPh8ZUB0XROkkxIg3Uk3yzY62FpHcbk=";
   };
 
   nativeBuildInputs = [ cython ];
