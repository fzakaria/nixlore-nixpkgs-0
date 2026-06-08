From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-ai-vision-imageanalysis: 39.0.0 -> 41.3.0
Date: Mon, 08 Jun 2026 14:08:36 +0000
Message-ID: <529536.patch.1c03975ba08b@nixpkgs.nixlore.dev>
In-Reply-To: <529536@nixpkgs.nixlore.dev>
References: <529536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529536/commits/1c03975ba08b0ff017a904992bb0096ef64b5267
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-ai-vision-imageanalysis/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
index 6d01ee1c78e4..d4ccea5d2a24 100644
--- a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
+++ b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-ai-vision-imageanalysis";
-  version = "39.0.0";
+  version = "41.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-python";
     tag = "azure-mgmt-containerservice_${finalAttrs.version}";
-    hash = "sha256-zufXc8LR4STHi/jjV0bcLsifcHIif2m+3Q/KZlsSkRw=";
+    hash = "sha256-15YMJA5uNCmBTzslzZKS3ITqPnN5lY0vpwEY4zIj/X0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdk/vision/azure-ai-vision-imageanalysis";
