From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-language-server: 1.24.0 -> 1.25.0
Date: Sun, 11 Oct 2026 01:26:55 +0000
Message-ID: <572653.patch.be6e64e8b039@nixpkgs.nixlore.dev>
In-Reply-To: <572653@nixpkgs.nixlore.dev>
References: <572653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572653/commits/be6e64e8b039a2585742492bae7d2a26933e5db8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaml-language-server/package.nix b/pkgs/by-name/ya/yaml-language-server/package.nix
index d5206d29f407..5bc760a2af9f 100644
--- a/pkgs/by-name/ya/yaml-language-server/package.nix
+++ b/pkgs/by-name/ya/yaml-language-server/package.nix
@@ -5,16 +5,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "yaml-language-server";
-  version = "1.24.0";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     owner = "redhat-developer";
     repo = "yaml-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-JIThwWGunUn4fHxPx7wBqi/F9aslNhWjcx11TvMyoDQ=";
+    hash = "sha256-VLF/LGenuCccWbWWxlGhOPulYtGTTBeNFPeVx1lT1wU=";
   };
 
-  npmDepsHash = "sha256-0jmq/4XpuZLjoRCxpGBZdGgfyvBTBBoT893o2mooCVw=";
+  npmDepsHash = "sha256-E3ItayNvoAceHYbZzYgmVkznmrwkuPBI+BIurQoYbfA=";
 
   strictDeps = true;
 
