From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-orgs: 0.200 -> 0.202
Date: Thu, 03 Dec 2026 19:31:26 +0000
Message-ID: <597183.patch.03c089c98a24@nixpkgs.nixlore.dev>
In-Reply-To: <597183@nixpkgs.nixlore.dev>
References: <597183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597183/commits/03c089c98a2457e1a1cd5ce10488e16556e735ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
index d47d0268c53a..ba547669933e 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-orgs/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-orgs";
-  version = "0.200";
+  version = "0.202";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-orgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+MNDj9Pz4IzTh/vLZtcBNqG7eQRdAMVvnMhQQ7HlO8w=";
+    hash = "sha256-rVHvz636bYM6S+cXgQ6fl89n3ktUL3Z+94DtXzMxUjc=";
   };
 
-  mvnHash = "sha256-fOSiuRORisrEHrngGjqj6IxfPvbl8By04RNKgaev77c=";
+  mvnHash = "sha256-ad56Me5xkJ8PoHIiifp1S0/2e3rxpkXO5M8WitTkYZo=";
 
   # no .git present, so give buildnumber a fallback and skip the spotless check
   mvnParameters = "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version} -DskipTests -Dspotless.check.skip=true";
