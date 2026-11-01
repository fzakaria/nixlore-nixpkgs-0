From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.4.26-4 -> 0.4.28-2
Date: Sun, 01 Nov 2026 20:13:30 +0000
Message-ID: <581911.patch.8197fcd781a3@nixpkgs.nixlore.dev>
In-Reply-To: <581911@nixpkgs.nixlore.dev>
References: <581911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581911/commits/8197fcd781a37ae6d638fe3366894324f73d6838
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 5ac631355995..2935bc239c8b 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-linux = "0.4.26-4";
-  hash_aarch64-linux = "sha256-jeIizZ0zJJZJTij5hjzdyVCYAq0hPEHnQi8VufY0Ftg=";
-  version_aarch64-darwin = "0.4.26-4";
-  hash_aarch64-darwin = "sha256-BfdXAzZwIteXXmQx51bglycDcGO7iBjVizZpYGkliok=";
-  version_x86_64-linux = "0.4.26-4";
-  hash_x86_64-linux = "sha256-LGKjipOtA8pdqu8ogEiAvhZ1Zng/+vwXPOLhyxC3VS4=";
+  version_aarch64-linux = "0.4.28-2";
+  hash_aarch64-linux = "sha256-ipmAY1bhZ4RMkp2uMNSfi+jEigqvaJXRfoUWPGY1vNM=";
+  version_aarch64-darwin = "0.4.28-2";
+  hash_aarch64-darwin = "sha256-+L5jTx7quqGdkATW3ouL+M2AWiLjSx+VONTXAs+IR3U=";
+  version_x86_64-linux = "0.4.28-2";
+  hash_x86_64-linux = "sha256-o+bPgjNpe+CorWhxGXtCQkKvPFo0ZnGu7VmVntfuvxE=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
