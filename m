From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.4.14.4 -> 0.4.15.2
Date: Mon, 01 Jun 2026 02:58:49 +0000
Message-ID: <526589.patch.3495957bf54e@nixpkgs.nixlore.dev>
In-Reply-To: <526589@nixpkgs.nixlore.dev>
References: <526589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526589/commits/3495957bf54e479ff752f50bc8ceec628371e5ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e57f864ab678570c3dae7534c96248a4192ddb4)
---
 pkgs/by-name/lm/lmstudio/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 39b4bd8c9719..aa5b2964ea8a 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-linux = "0.4.14-4";
-  hash_aarch64-linux = "sha256-mlPeSTPUVJ8C7zheuX7ZJnDFQtg9oTg/LBqXJrbPfMs=";
-  version_aarch64-darwin = "0.4.14-4";
-  hash_aarch64-darwin = "sha256-9Kcj+IA5DhJuxSetKCHCPJ5GECCpnjnZlYPXD9jafy0=";
-  version_x86_64-linux = "0.4.14-4";
-  hash_x86_64-linux = "sha256-oDPL/m1Ghutxmi3iumsy2/Hs6Bp8UDWsJeup1Vlu/i8=";
+  version_aarch64-linux = "0.4.15-2";
+  hash_aarch64-linux = "sha256-HnxdikjdUPoQkHMGLHC7TJylj5ad5UWnFMkyjj/8haU=";
+  version_aarch64-darwin = "0.4.15-2";
+  hash_aarch64-darwin = "sha256-Spe/d34X4V8LAheaLFQ68NvDo09FrshDrV0RLO+24sU=";
+  version_x86_64-linux = "0.4.15-2";
+  hash_x86_64-linux = "sha256-M7doFWVEyzcDJF4M+h4WKR+Q45yn3FZc2vZbzjYWBPE=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
