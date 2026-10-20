From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ingredient-parser-nlp: 2.8.0 -> 2.10.0
Date: Tue, 20 Oct 2026 16:06:12 +0000
Message-ID: <576462.patch.e5c5d21f3835@nixpkgs.nixlore.dev>
In-Reply-To: <576462@nixpkgs.nixlore.dev>
References: <576462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576462/commits/e5c5d21f3835f244e35e61d8587bbbbe151b7e29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ingredient-parser-nlp/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ingredient-parser-nlp/default.nix b/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
index 0536abbdc35d..232adb88edd7 100644
--- a/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
+++ b/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage rec {
   pname = "ingredient-parser-nlp";
-  version = "2.8.0";
+  version = "2.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strangetom";
     repo = "ingredient-parser";
     tag = version;
-    hash = "sha256-oIHuk3xU65kewoTdxdnaTFL0uJt2bDOyXn+nT7Jc60c=";
+    hash = "sha256-pCmfUtxNP8Ei5DsvqDLRqqs0fLMUrgTr6mbXKBUEgw0=";
   };
 
   build-system = [ setuptools ];
