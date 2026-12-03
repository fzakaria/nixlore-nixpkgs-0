From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-discord: 1.3.1 -> 1.4.0
Date: Thu, 03 Dec 2026 19:26:36 +0000
Message-ID: <597180.patch.eb74a7d963df@nixpkgs.nixlore.dev>
In-Reply-To: <597180@nixpkgs.nixlore.dev>
References: <597180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597180/commits/eb74a7d963dfcaa5bf48e50aa5ba6f35015c8278
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 7ff8bdbc7a19..3d84454b784d 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-discord";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "iForged";
     repo = "keycloak-discord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xTGXETkE5Ct+h3mYbj3VUoQhi5Wx5oZqz3G1uN0pDns=";
+    hash = "sha256-z9+sHdAMyhTioygaa3Jduq5ZwRmGE/zX+fsO5c5gX5A=";
   };
 
-  mvnHash = "sha256-GNLCvYnFXmnU3qGdUE6tDXLUSe8H3p+ABTO5lm5gxfs=";
+  mvnHash = "sha256-BQ4R9q04KQnE4cPIJWbbCKzg/SSTyKGwZLAgr5wtato=";
 
   strictDeps = true;
   __structuredAttrs = true;
