From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-home-idp-discovery: 26.2.1 -> 26.2.2
Date: Thu, 30 Jul 2026 02:03:37 +0000
Message-ID: <547281.patch.5aa3b724e744@nixpkgs.nixlore.dev>
In-Reply-To: <547281@nixpkgs.nixlore.dev>
References: <547281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547281/commits/5aa3b724e744fc86e935abe4fd86fdf7b88674ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keycloak/keycloak-home-idp-discovery/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
index 7cd29ceaaeaf..ab5cb4784f1c 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-home-idp-discovery";
-  version = "26.2.1";
+  version = "26.2.2";
 
   src = fetchFromGitHub {
     owner = "sventorben";
     repo = "keycloak-home-idp-discovery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4zZVDl50LOYv6OeBsBevxM9u3PNQPrn4ZxSNTa8dN7M=";
+    hash = "sha256-EshNZ7COraluW7zyj6BB0yo390ms2nBbB7mCnKcOPtw=";
   };
 
-  mvnHash = "sha256-+Urd07v2mYQjPCGAP4OnJr/dE/lmLrq8M7RAEdhyX3Y=";
+  mvnHash = "sha256-cz5GFZ4IWTHe3o0fr1BRVRqIiutGLECuUoVl9I8gsW4=";
 
   # e2e tests need docker (testcontainers/selenium)
   mvnParameters = "-DskipTests";
