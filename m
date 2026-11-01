From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.genai-prices: 0.1.13 -> 0.2.1
Date: Sun, 01 Nov 2026 14:58:28 +0000
Message-ID: <581792.patch.ec46cbe38986@nixpkgs.nixlore.dev>
In-Reply-To: <581792@nixpkgs.nixlore.dev>
References: <581792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581792/commits/ec46cbe38986ca9f85f1dfca04637e1554828f60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/genai-prices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/genai-prices/default.nix b/pkgs/development/python-modules/genai-prices/default.nix
index d83d3de3990d..5a2aaa95bd3c 100644
--- a/pkgs/development/python-modules/genai-prices/default.nix
+++ b/pkgs/development/python-modules/genai-prices/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "genai-prices";
-  version = "0.1.13";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "genai-prices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zl30BDd6RJaTAS+5EF1HtpyHoPMEyqJifCnyhaQ1pUo=";
+    hash = "sha256-TKfRr36shyLlBP6i6pdr6gBIRdB1Vpy2h1eKbKIX2N8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
