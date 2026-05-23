From: "loganphinney" <logan.phinney10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-signing-helper: 1.7.3 -> 1.8.3
Date: Sat, 23 May 2026 19:12:15 +0000
Message-ID: <523446.patch.f31cca0a4d72@nixpkgs.nixlore.dev>
In-Reply-To: <523446@nixpkgs.nixlore.dev>
References: <523446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523446/commits/f31cca0a4d729f8db9a7338908a1edf64e62835c
X-GitHub-Login: loganphinney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-signing-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
index cbdc365f203f..8ddf8b256abe 100644
--- a/pkgs/by-name/aw/aws-signing-helper/package.nix
+++ b/pkgs/by-name/aw/aws-signing-helper/package.nix
@@ -6,15 +6,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-signing-helper";
-  version = "1.7.3";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "rolesanywhere-credential-helper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6EtWOcSFSxvOkDXf1/OL6IoHv25+FMGGCbh/vjzkH6U=";
+    hash = "sha256-5FujepNYa9qAwGlb/qeoL55EaVH+tIum6JiuMdKpiAA=";
   };
-  vendorHash = "sha256-acr1A+Yj+azdTaGHlNVW1ADMEFTpAVhUAP1yWkUpJ38=";
+  vendorHash = "sha256-AEdmaFPwh0dCYHISfHNcVADmuiiYTyL3qwJja73jZv8=";
 
   checkPhase = ''
     runHook preCheck
