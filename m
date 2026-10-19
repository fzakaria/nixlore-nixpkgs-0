From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/84] keycloak-remember-me-authenticator: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:04 +0000
Message-ID: <575970.patch.bd8fcb38913b@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/bd8fcb38913b7ab8e201f39111c114159c6a20fe
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keycloak/keycloak-remember-me-authenticator/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
index fbe119d2639f..90fbf9760ac6 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-zIFWbv02wbf3D6Weyc8N4YM+fFFxnve0ti5yS52KN3c=";
   };
 
-  mvnHash = "sha256-Dqz6CTJaSdv0rVlzw3HzyUVkVqM4DMBrnjRMfmcK92E=";
+  mvnHash = "sha256-yKLRWqQL8fQna+kmPkQ+RjsPrPr0mkgRWeq5QEel8J8=";
 
   strictDeps = true;
   __structuredAttrs = true;
