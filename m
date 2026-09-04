From: "alexbunt" <git@alexbunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huggingface-hub: 1.28.0 -> 1.30.0
Date: Fri, 04 Sep 2026 16:46:23 +0000
Message-ID: <559957.patch.b4d5e0346916@nixpkgs.nixlore.dev>
In-Reply-To: <559957@nixpkgs.nixlore.dev>
References: <559957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559957/commits/b4d5e03469169de8a6791ced727c05465b904a2c
X-GitHub-Login: UnluckyParsnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huggingface-hub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 8d97c623bc5d..1e0b3a899016 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huggingface-hub";
-  version = "1.28.0";
+  version = "1.30.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nUdBUBLM2NivmQiumY36GfUYREl+4hRszlJEM6ryj1w=";
+    hash = "sha256-43yZ9wOmCaGw8wcuD0j91kKYwzgf9xqSTabYJaA+tDg=";
   };
 
   build-system = [ setuptools ];
