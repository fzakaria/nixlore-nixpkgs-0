From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-magic-link: 0.92 -> 0.94
Date: Fri, 30 Oct 2026 23:13:45 +0000
Message-ID: <581177.patch.dd2174768b1e@nixpkgs.nixlore.dev>
In-Reply-To: <581177@nixpkgs.nixlore.dev>
References: <581177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581177/commits/dd2174768b1e97a71862dad9a7afea982a0bf02f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
index f1205a894863..933be3168fc9 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-magic-link";
-  version = "0.92";
+  version = "0.94";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-magic-link";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X6yi96Fqs72lcZrXsF5FclobUkTzlIOJSvd+V+6+1iY=";
+    hash = "sha256-Qdi66Hnh6u1uQDRCphe23fWzZHl+n8+RTTquShusRoQ=";
   };
 
-  mvnHash = "sha256-mcJYjlysePwlZz30H8mgspKrsaU2PkzOvahczbn6Bns=";
+  mvnHash = "sha256-DM5ZnE98r+IS78b30BO4pq9gqQAD9po+FPr1MuQES1Q=";
 
   # skip the spotless git check and sandbox-incompatible unit tests
   mvnParameters = "-DskipTests -Dspotless.check.skip=true";
