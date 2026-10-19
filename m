From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/84] keycloak-discord: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:00 +0000
Message-ID: <575970.patch.8eceab5b5126@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/8eceab5b51267fd59c8455c450b3e84050854025
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 3f4bcdc8504b..7ff8bdbc7a19 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-xTGXETkE5Ct+h3mYbj3VUoQhi5Wx5oZqz3G1uN0pDns=";
   };
 
-  mvnHash = "sha256-bLGIq9wDfppYbzLT9U3E+IPTjzCiAPRCVsjBfsNvgD8=";
+  mvnHash = "sha256-GNLCvYnFXmnU3qGdUE6tDXLUSe8H3p+ABTO5lm5gxfs=";
 
   strictDeps = true;
   __structuredAttrs = true;
