From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloup: 3.0.8 -> 3.0.9
Date: Tue, 07 Apr 2026 16:28:47 +0000
Message-ID: <507651.patch.3de646d9e01a@nixpkgs.nixlore.dev>
In-Reply-To: <507651@nixpkgs.nixlore.dev>
References: <507651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507651/commits/3de646d9e01af7e34750b847b56225bcfa4edd95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
index cecf149c6463..5944b23fca21 100644
--- a/pkgs/development/python-modules/cloup/default.nix
+++ b/pkgs/development/python-modules/cloup/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "cloup";
-  version = "3.0.8";
+  version = "3.0.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+RwICnJRlt33T+q9YlAmb0Zul/wW3+Iadiz2vGvrPss=";
+    hash = "sha256-UZ9STTxkBA5JoIZrX8C/1q8+rA09aksrULM6sCR9stc=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
