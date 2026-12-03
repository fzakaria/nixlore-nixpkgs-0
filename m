From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cliproxyapi: 8.1.4 -> 8.1.8
Date: Thu, 03 Dec 2026 05:33:49 +0000
Message-ID: <596918.patch.acb041693017@nixpkgs.nixlore.dev>
In-Reply-To: <596918@nixpkgs.nixlore.dev>
References: <596918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596918/commits/acb0416930176e53bf2a8746ad83831a2505426b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b36e471d1f9e8d5cd1813c4978345c91ef0091d)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 13bf2dd737f3..35553c749bff 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.4";
+  version = "8.1.8";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CVS+CVULKVRxAOaKunbIwDfEENPK9YX/zFXBAMIXN8c=";
+    hash = "sha256-jkx9qG5M7i3lIfde+vnTmC89IHq4bE28pK5xJohdE2Q=";
   };
 
   vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
