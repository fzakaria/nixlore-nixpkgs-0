From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pydantic-ai-harness: drop no longer required relax deps
Date: Sun, 27 Sep 2026 22:39:47 +0000
Message-ID: <567683.patch.2fef951ba2fa@nixpkgs.nixlore.dev>
In-Reply-To: <567683@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683/commits/2fef951ba2faf73381c2d5d149bd2cc5fdd5539f
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-ai-harness/default.nix           | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-harness/default.nix b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
index 97ebf7293bd7..6327ed55f576 100644
--- a/pkgs/development/python-modules/pydantic-ai-harness/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
@@ -45,11 +45,6 @@ buildPythonPackage (finalAttrs: {
     pydantic-ai-slim
   ];
 
-  # remove when #567678 is merged
-  pythonRelaxDeps = [
-    "json-repair"
-  ];
-
   pythonImportsCheck = [ "pydantic_ai_harness" ];
 
   meta = {
