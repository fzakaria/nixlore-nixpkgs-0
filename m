From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-orgs: 0.188 -> 0.192
Date: Sun, 18 Oct 2026 09:42:51 +0000
Message-ID: <575543.patch.b0be9b2c0f95@nixpkgs.nixlore.dev>
In-Reply-To: <575543@nixpkgs.nixlore.dev>
References: <575543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575543/commits/b0be9b2c0f95a79e05684e700ddb355cf628fbf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index 1ebe41ecfc0d..aa83e82e3ffd 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-orgs";
-  version = "0.188";
+  version = "0.192";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-orgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QNCv2U8v/DHSTCQPXsv3PkzUc2gdMdnDjFzZHZWVeMY=";
+    hash = "sha256-wzOLb+2P9cZh7ka9DZ3BKw5DknPxBRuAVje1Ku4xq4w=";
   };
 
-  mvnHash = "sha256-VkkDHVW2pffMRoV+pTVmqP/FWrHep+1tQ+7LJ3s6VZg=";
+  mvnHash = "sha256-ILigQLgDTCFij4wZzbYw0fZW3XQJTqyGWs2hofr2kGk=";
 
   # no .git present, so give buildnumber a fallback and skip the spotless check
   mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version} -DskipTests -Dspotless.check.skip=true";
