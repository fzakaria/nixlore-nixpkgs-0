From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: 0.0.369 -> 0.0.371
Date: Fri, 19 Dec 2025 03:20:10 +0000
Message-ID: <472258.patch.8439c97fda65@nixpkgs.nixlore.dev>
In-Reply-To: <472258@nixpkgs.nixlore.dev>
References: <472258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472258/commits/8439c97fda65c8b162c7b04dd91f9ad5d345f4c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 51615dede2cd..012d5018cbbf 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "0.0.369";
+  version = "0.0.371";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@github/copilot/-/copilot-${finalAttrs.version}.tgz";
-    hash = "sha256-6PBJf7LMUYrl3kIgR1rYkxLk19H7VjnIPVPOMq6Fwoc=";
+    hash = "sha256-ASR4ptdjZxisojLJfZ4Klu9wNP+HK8dgFFqDBa4qnHU=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
