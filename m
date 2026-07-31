From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyscale: 0.5.0 -> 0.7.0
Date: Fri, 31 Jul 2026 18:25:09 +0000
Message-ID: <547863.patch.ed0a9719660d@nixpkgs.nixlore.dev>
In-Reply-To: <547863@nixpkgs.nixlore.dev>
References: <547863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547863/commits/ed0a9719660d1cffef0137a81f78c6097a3ba897
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyscale/default.nix b/pkgs/development/python-modules/cyscale/default.nix
index b47e6c501615..bbf686020d2e 100644
--- a/pkgs/development/python-modules/cyscale/default.nix
+++ b/pkgs/development/python-modules/cyscale/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyscale";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "latent-to";
     repo = "cyscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/Jhg7n28rjiNyuthX9cCbOtpyfPp0xgBaUpiZ1pBxRA=";
+    hash = "sha256-vsicGsl5Mcpb3zXdPDLX6RdGeCn/fPwT2S5k1SdLDWk=";
   };
 
   build-system = [ setuptools ];
