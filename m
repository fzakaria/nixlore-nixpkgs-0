From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.genai-prices: 0.2.3 -> 0.3.0
Date: Wed, 25 Nov 2026 05:55:00 +0000
Message-ID: <592840.patch.89ccc54e388b@nixpkgs.nixlore.dev>
In-Reply-To: <592840@nixpkgs.nixlore.dev>
References: <592840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592840/commits/89ccc54e388b5e7318f8045c19c0941e07b623fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/genai-prices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/genai-prices/default.nix b/pkgs/development/python-modules/genai-prices/default.nix
index 23023bc0a417..e21c922f7343 100644
--- a/pkgs/development/python-modules/genai-prices/default.nix
+++ b/pkgs/development/python-modules/genai-prices/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "genai-prices";
-  version = "0.2.3";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "genai-prices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cn3WwQ/53WzF7xgOqqteyWecvajuDZKnIXO6rlD2W20=";
+    hash = "sha256-yMfNdSlhTiLy2eUsYKMZ5tP+1RuckOytW53v3mWS9JM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
