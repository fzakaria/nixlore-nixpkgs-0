From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/84] keycloak-config-cli: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:09 +0000
Message-ID: <575970.patch.c81b495c7292@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/c81b495c7292f7e550c608240d9f25538e547c58
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak-config-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak-config-cli/package.nix b/pkgs/by-name/ke/keycloak-config-cli/package.nix
index 0b9dd01d2955..220519e9baf1 100644
--- a/pkgs/by-name/ke/keycloak-config-cli/package.nix
+++ b/pkgs/by-name/ke/keycloak-config-cli/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-dSeLn9YaT0k6Mg8cxmoDoEtvjrzkyETvI4dt+q/Wj3A=";
   };
 
-  mvnHash = "sha256-Ff9ra9ruPJ8PA0bmC8uU8PiNqjtJoR4U04veZAqZ3sM=";
+  mvnHash = "sha256-8ZRh4cLYOD3V5ccv+Iv9ND7ctMhniGK4bAVeRriOqb8=";
 
   # The pom.xml declares org.yaml:snakeyaml twice: once with a version and
   # once without. Maven >= 3.10 rejects duplicate dependencies as a model
