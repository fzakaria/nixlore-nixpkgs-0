From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perplexityai: 0.46.1 -> 0.50.0
Date: Sat, 28 Nov 2026 21:32:36 +0000
Message-ID: <594732.patch.fe93f7cda16b@nixpkgs.nixlore.dev>
In-Reply-To: <594732@nixpkgs.nixlore.dev>
References: <594732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594732/commits/fe93f7cda16b48afe909df26ebbc6dba92eff5fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/perplexityai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
index 51282fb0c02c..849946fe8fd7 100644
--- a/pkgs/development/python-modules/perplexityai/default.nix
+++ b/pkgs/development/python-modules/perplexityai/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "perplexityai";
-  version = "0.46.1";
+  version = "0.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "perplexity-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+lX9vG2/a7OMzSyePMXDCm3ymf5DIdGhrMDHBynfAi0=";
+    hash = "sha256-AkRgxHEnDAuItDU9bSpQ+ZPAR5vnfVkT/X1RoToTnwY=";
   };
 
   # The license classifier conflicts with the SPDX license expression
