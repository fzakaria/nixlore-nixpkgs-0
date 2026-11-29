From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.azure-devops: 1.0.11 -> 1.0.12
Date: Sun, 29 Nov 2026 17:36:10 +0000
Message-ID: <595144.patch.8a33c844c0d9@nixpkgs.nixlore.dev>
In-Reply-To: <595144@nixpkgs.nixlore.dev>
References: <595144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595144/commits/8a33c844c0d96b836df69c1399c131d946e851ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 4207cedcb0af..2571566846dd 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -145,9 +145,9 @@
 
   azure-devops = mkAzExtension rec {
     pname = "azure-devops";
-    version = "1.0.11";
+    version = "1.0.12";
     url = "https://github.com/Azure/azure-cli-extensions/releases/download/azure-devops-${version}/azure_devops-${version}-py2.py3-none-any.whl";
-    hash = "sha256-lhAlOnAnr0ttP7zqzt3KoKl65auQKUOZMSoOyXUDcVs=";
+    hash = "sha256-A614RDI+bLPGdbGml6+DNoOw9tcg8RO6Ugb4PNy4h1U=";
     description = "Tools for managing Azure DevOps";
     propagatedBuildInputs = with python3Packages; [ distro ];
     meta.maintainers = with lib.maintainers; [ katexochen ];
