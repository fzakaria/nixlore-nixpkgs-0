From: "Wiredsource" <wiredsource@yahoo.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update github-copilot-cli version to 0.0.417
Date: Wed, 25 Feb 2026 07:31:33 +0000
Message-ID: <493928.patch.7567660267e4@nixpkgs.nixlore.dev>
In-Reply-To: <493928@nixpkgs.nixlore.dev>
References: <493928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493928/commits/7567660267e44d464f39dd13d96ef90e64f4deae
X-GitHub-Login: wiredsource
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated github copilot cli to 0.0.417
---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 01c1ed7a6154..9459aaa219b0 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "0.0.362";
+  version = "0.0.417";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@github/copilot/-/copilot-${finalAttrs.version}.tgz";
-    hash = "sha256-9mgxPqRvST5biM/0/GavF2yvgnIdk1Irdp/FcQTB1iU=";
+    hash = "sha256-7a1069ece84f247e98fdc01a09bc7c1c4661ca0e";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
