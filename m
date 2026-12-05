From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.4.28-2 -> 0.4.30-2
Date: Sat, 05 Dec 2026 06:16:39 +0000
Message-ID: <597817.patch.32ce0e538128@nixpkgs.nixlore.dev>
In-Reply-To: <597817@nixpkgs.nixlore.dev>
References: <597817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597817/commits/32ce0e5381282482b2b65a2fa1b8910e1d65c83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 2935bc239c8b..e2b498986235 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-linux = "0.4.28-2";
-  hash_aarch64-linux = "sha256-ipmAY1bhZ4RMkp2uMNSfi+jEigqvaJXRfoUWPGY1vNM=";
-  version_aarch64-darwin = "0.4.28-2";
-  hash_aarch64-darwin = "sha256-+L5jTx7quqGdkATW3ouL+M2AWiLjSx+VONTXAs+IR3U=";
-  version_x86_64-linux = "0.4.28-2";
-  hash_x86_64-linux = "sha256-o+bPgjNpe+CorWhxGXtCQkKvPFo0ZnGu7VmVntfuvxE=";
+  version_aarch64-linux = "0.4.30-2";
+  hash_aarch64-linux = "sha256-Da+WGKYlNbVf0wERYYsriKDzZUTlfJj6+Gqe8gNQ48A=";
+  version_aarch64-darwin = "0.4.30-2";
+  hash_aarch64-darwin = "sha256-AUaZNvzTkxlsG4qDss9bIgtPZowOXuj8mfWgLPN85mY=";
+  version_x86_64-linux = "0.4.30-2";
+  hash_x86_64-linux = "sha256-MI10eQ07RB6KMCnpbGmT9EMJ2jzDVLPw5G7pwQovSUQ=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
