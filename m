From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perplexityai: 0.50.0 -> 0.51.0
Date: Tue, 08 Dec 2026 16:40:18 +0000
Message-ID: <599483.patch.c326f75fa42d@nixpkgs.nixlore.dev>
In-Reply-To: <599483@nixpkgs.nixlore.dev>
References: <599483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599483/commits/c326f75fa42d556d0b31813c26a1f955e295f1d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/perplexityai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
index 849946fe8fd7..4f699a248214 100644
--- a/pkgs/development/python-modules/perplexityai/default.nix
+++ b/pkgs/development/python-modules/perplexityai/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "perplexityai";
-  version = "0.50.0";
+  version = "0.51.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "perplexity-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AkRgxHEnDAuItDU9bSpQ+ZPAR5vnfVkT/X1RoToTnwY=";
+    hash = "sha256-44HryZMoR52hHFQi/qIZuXL+C7Tn88SATsE7Be52Vp4=";
   };
 
   # The license classifier conflicts with the SPDX license expression
