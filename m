From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/84] keycloak-home-idp-discovery: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:02 +0000
Message-ID: <575970.patch.72d427cbac3a@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/72d427cbac3a8b6cdc25260500650696d9ea8477
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
index ab5cb4784f1c..731a02f5edcc 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-EshNZ7COraluW7zyj6BB0yo390ms2nBbB7mCnKcOPtw=";
   };
 
-  mvnHash = "sha256-cz5GFZ4IWTHe3o0fr1BRVRqIiutGLECuUoVl9I8gsW4=";
+  mvnHash = "sha256-UcLHMd/AieezdJewXXMsd4ToZaNncHoeCt5ZU3BzF7w=";
 
   # e2e tests need docker (testcontainers/selenium)
   mvnParameters = "-DskipTests";
