From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-restrict-client-auth: 26.1.0 -> 26.1.1
Date: Thu, 30 Jul 2026 02:00:09 +0000
Message-ID: <547279.patch.163bf70b6fa4@nixpkgs.nixlore.dev>
In-Reply-To: <547279@nixpkgs.nixlore.dev>
References: <547279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547279/commits/163bf70b6fa4fb684ba81f115dd8efca65ec7030
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keycloak/keycloak-restrict-client-auth/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
index 139694fea8ce..3891294c4d97 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
@@ -7,16 +7,16 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-restrict-client-auth";
-  version = "26.1.0";
+  version = "26.1.1";
 
   src = fetchFromGitHub {
     owner = "sventorben";
     repo = "keycloak-restrict-client-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nQ2AwXhSUu5RY/BbxXE2OXgEb7Zf6FfrGP5tfbgAXk8=";
+    hash = "sha256-QqTeR3h4I4G6yNZKgU8gsA9GZVyKRJAXx5Boydor2U8=";
   };
 
-  mvnHash = "sha256-Q/UKZ4oe7T2pVRb8U0SoyvxUMgUn9grlDJPxlU9wLg4=";
+  mvnHash = "sha256-S3fNjak6WzoXqBBWigTx83HpF8NQs9mLXVlUn3wo9jM=";
 
   strictDeps = true;
   __structuredAttrs = true;
