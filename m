From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli-bin: 0.68.0 -> 0.71.1
Date: Wed, 25 Nov 2026 02:49:21 +0000
Message-ID: <592793.patch.1f58e725f204@nixpkgs.nixlore.dev>
In-Reply-To: <592793@nixpkgs.nixlore.dev>
References: <592793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592793/commits/1f58e725f204af9bca65af88077fb7cae87c45f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index c721eae58049..4562c4d0af83 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.68.0";
+  version = "0.71.1";
 
   src = fetchzip {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini-cli-bundle.zip";
-    hash = "sha256-R4GjX4ljJczsntIaRJz+ye0mtgKyuZquu68pOx7y20Y=";
+    hash = "sha256-yxmc1dijTpg2ovDwdSmIufaC359PwJ8sVVVm5Kb9QoM=";
     stripRoot = false;
   };
 
