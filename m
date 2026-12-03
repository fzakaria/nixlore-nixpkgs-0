From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.12 -> 5.12.14
Date: Thu, 03 Dec 2026 08:04:47 +0000
Message-ID: <596955.patch.03c9dad0e683@nixpkgs.nixlore.dev>
In-Reply-To: <596955@nixpkgs.nixlore.dev>
References: <596955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596955/commits/03c9dad0e683f344270345088cc88a986246a068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86d087b2be702977803c70c5234bd70a4acdea04)
---
 pkgs/by-name/so/sope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index fb3c4832461b..dc1f0de15f75 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,13 +14,13 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.12";
+  version = "5.12.14";
 
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sope";
     rev = "SOPE-${version}";
-    hash = "sha256-DnWUss4nWvgNshL0dQcfUvDriJSEhz6GY/l4nu6xgDM=";
+    hash = "sha256-vvjvnSQSwnmD1K/YQmBU5jZr0OmBUNqCzhPRRZmZ4qo=";
   };
 
   postPatch = ''
