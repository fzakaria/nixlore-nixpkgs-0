From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.connectedk8s: 1.11.0 -> 1.11.6
Date: Sun, 29 Nov 2026 09:32:55 +0000
Message-ID: <594958.patch.20b3b4ba4121@nixpkgs.nixlore.dev>
In-Reply-To: <594958@nixpkgs.nixlore.dev>
References: <594958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594958/commits/20b3b4ba4121b374161bed2577804980341cb6ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 4207cedcb0af..15f0ce4f782f 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -218,9 +218,9 @@
 
   connectedk8s = mkAzExtension rec {
     pname = "connectedk8s";
-    version = "1.11.0";
+    version = "1.11.6";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/connectedk8s-${version}-py2.py3-none-any.whl";
-    hash = "sha256-Hl/+mS1Aj5Vsq2VFWrJuYmhXglt/wCr0ld67tK+tMak=";
+    hash = "sha256-UIBAC6Bt/4xP3iAD4u5cwV9y/6YZhk/IpqjLlkRYQh0=";
     description = "Microsoft Azure Command-Line Tools Connectedk8s Extension";
     pythonRelaxDeps = [
       "azure-mgmt-hybridcompute"
