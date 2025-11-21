From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.connectedk8s: 1.9.3 -> 1.11.0
Date: Fri, 21 Nov 2025 01:27:43 +0000
Message-ID: <463602.patch.bb713844aee5@nixpkgs.nixlore.dev>
In-Reply-To: <463602@nixpkgs.nixlore.dev>
References: <463602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463602/commits/bb713844aee546057f5064ab2676f8008e3a7213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: R. Ryantm <ryantm-bot@ryantm.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d4c26f40253a..58cd04ab83d7 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -196,14 +196,15 @@
 
   connectedk8s = mkAzExtension rec {
     pname = "connectedk8s";
-    version = "1.9.3";
+    version = "1.11.0";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/connectedk8s-${version}-py2.py3-none-any.whl";
-    hash = "sha256-4OuN92PXzIWgOWhWu/S4ofQ4AbITH6XSG1soUOljY+8=";
+    hash = "sha256-Hl/+mS1Aj5Vsq2VFWrJuYmhXglt/wCr0ld67tK+tMak=";
     description = "Microsoft Azure Command-Line Tools Connectedk8s Extension";
     propagatedBuildInputs = with python3Packages; [
       azure-graphrbac
       azure-mgmt-hybridcompute
       kubernetes
+      oras
       pycryptodome
       pyyaml
     ];
