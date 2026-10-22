From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-language-server: 1.25.0 -> 2.0.0
Date: Thu, 22 Oct 2026 10:47:35 +0000
Message-ID: <577278.patch.312a807ebf37@nixpkgs.nixlore.dev>
In-Reply-To: <577278@nixpkgs.nixlore.dev>
References: <577278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577278/commits/312a807ebf37969d2b53c3201c181f37f7408908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaml-language-server/package.nix b/pkgs/by-name/ya/yaml-language-server/package.nix
index 5bc760a2af9f..8b6dc0c593bf 100644
--- a/pkgs/by-name/ya/yaml-language-server/package.nix
+++ b/pkgs/by-name/ya/yaml-language-server/package.nix
@@ -5,16 +5,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "yaml-language-server";
-  version = "1.25.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "redhat-developer";
     repo = "yaml-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-VLF/LGenuCccWbWWxlGhOPulYtGTTBeNFPeVx1lT1wU=";
+    hash = "sha256-tahzUtzi+p8SPivvVl5txUjnVCGTjGT6nuS+kLMAuEw=";
   };
 
-  npmDepsHash = "sha256-E3ItayNvoAceHYbZzYgmVkznmrwkuPBI+BIurQoYbfA=";
+  npmDepsHash = "sha256-firOmhVhj0vc3MI8gC5Yq/cx2WYTIjzExhbN5bH8vKg=";
 
   strictDeps = true;
 
