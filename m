From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.containerapp: 1.3.0b2 -> 1.3.0b6
Date: Sat, 21 Nov 2026 00:03:33 +0000
Message-ID: <591084.patch.098fcc277298@nixpkgs.nixlore.dev>
In-Reply-To: <591084@nixpkgs.nixlore.dev>
References: <591084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591084/commits/098fcc277298fe20cd9fd5a129cd76478c660899
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 879639500677..b0bc787999af 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -218,9 +218,9 @@
 
   containerapp = mkAzExtension rec {
     pname = "containerapp";
-    version = "1.3.0b2";
+    version = "1.3.0b6";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/containerapp-${version}-py2.py3-none-any.whl";
-    hash = "sha256-Br/cfKFTkqcjGRCXAbHqfwTe4g49F3zbj/tzp/O+giI=";
+    hash = "sha256-FkcY78RGjJSZbbe5PX8k9FC88QjBUt7a7uYgynec3Lw=";
     description = "Microsoft Azure Command-Line Tools Containerapp Extension";
     pythonRelaxDeps = [ "kubernetes" ];
     propagatedBuildInputs = with python3Packages; [
