From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.k8s-configuration: 2.2.0 -> 2.3.0
Date: Fri, 21 Nov 2025 02:22:24 +0000
Message-ID: <463613.patch.dfd8c8fdb9a2@nixpkgs.nixlore.dev>
In-Reply-To: <463613@nixpkgs.nixlore.dev>
References: <463613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463613/commits/dfd8c8fdb9a2f67ce33d7efa67d61f07a1a94182
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d4c26f40253a..13f234ebdbe8 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -251,9 +251,9 @@
 
   k8s-configuration = mkAzExtension rec {
     pname = "k8s-configuration";
-    version = "2.2.0";
+    version = "2.3.0";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/k8s_configuration-${version}-py3-none-any.whl";
-    hash = "sha256-aRdNy3aH+xfLNK7asYqok9aw6RedEcAQqOUKxtIwRwg=";
+    hash = "sha256-ABkAYL19wQIiB+xuu2y/9otpSh/SSxgbuXhv5RrHP2c=";
     description = "Microsoft Azure Command-Line Tools K8s-configuration Extension";
     propagatedBuildInputs = with python3Packages; [
       pycryptodome
