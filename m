From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.8.1 -> 26.8.2
Date: Thu, 05 Nov 2026 17:20:53 +0000
Message-ID: <583693.patch.50ee8fcece08@nixpkgs.nixlore.dev>
In-Reply-To: <583693@nixpkgs.nixlore.dev>
References: <583693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583693/commits/50ee8fcece0838e29fbc92a5a1393dcf291f0dd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keycloak/keycloak/releases/tag/26.8.2

(cherry picked from commit b0be603001e7f78fad842773baf99e6e2098ff6f)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index c506e86042d8..e57aad176db7 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.8.1";
+  version = "26.8.2";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-OR/BHY56y0htVDiFYk6RcPqYu2RdH26ShC7+20G0Jo0=";
+    hash = "sha256-peU4/rSl5/VSNpwVht3+SD7ErJAd8m5VQ8iWMlMTSS4=";
   };
 
   nativeBuildInputs = [
