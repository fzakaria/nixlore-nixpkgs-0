From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/84] keycloak-secrets-vault-provider: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:07 +0000
Message-ID: <575970.patch.cc0687f2aaaf@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/cc0687f2aaaffc985c2a2630afb68d5da6801c21
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keycloak/keycloak-secrets-vault-provider/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
index bb7cb1df94c6..cae475cdb0ad 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-7ttjTm3D+dDiw+00pK4yvDFNCuXFmapPKnOY7vfa2Ac=";
   };
 
-  mvnHash = "sha256-AJwt6JnNAffXzazWI2fIUMp5j/Fm5LRhO31bOUOl7g0=";
+  mvnHash = "sha256-OWjY97aeRApZMQFXH0E+PcNJZIgEzYwp7K9Xsq3A6ho=";
 
   strictDeps = true;
   __structuredAttrs = true;
