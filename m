From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.azure-devops: 1.0.9 -> 1.0.10
Date: Sun, 25 Oct 2026 10:40:26 +0000
Message-ID: <578746.patch.39c518042b10@nixpkgs.nixlore.dev>
In-Reply-To: <578746@nixpkgs.nixlore.dev>
References: <578746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578746/commits/39c518042b1059aea559a9439f478be37d9b907a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d94025fa4693..3be3ec6cb9ab 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -127,9 +127,9 @@
 
   azure-devops = mkAzExtension rec {
     pname = "azure-devops";
-    version = "1.0.9";
+    version = "1.0.10";
     url = "https://github.com/Azure/azure-cli-extensions/releases/download/azure-devops-${version}/azure_devops-${version}-py2.py3-none-any.whl";
-    hash = "sha256-60k73FESyFUzgsEPSW4DTcnYkhpFA9qj+JgxQ5nj/MU=";
+    hash = "sha256-yzgCH3bPk5BfdZydG0tEG97s/JjUFBzibdeyma8apW4=";
     description = "Tools for managing Azure DevOps";
     propagatedBuildInputs = with python3Packages; [ distro ];
     meta.maintainers = with lib.maintainers; [ katexochen ];
