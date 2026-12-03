From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-restrict-client-auth: 26.1.1 -> 26.2.0
Date: Thu, 03 Dec 2026 05:19:40 +0000
Message-ID: <596916.patch.0a5be8625cf6@nixpkgs.nixlore.dev>
In-Reply-To: <596916@nixpkgs.nixlore.dev>
References: <596916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596916/commits/0a5be8625cf65d3c95a9a1480f86e0a0e844c158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keycloak/keycloak-restrict-client-auth/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
index fc8ec65000e9..3322ceda54fe 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
@@ -7,16 +7,16 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "keycloak-restrict-client-auth";
-  version = "26.1.1";
+  version = "26.2.0";
 
   src = fetchFromGitHub {
     owner = "sventorben";
     repo = "keycloak-restrict-client-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QqTeR3h4I4G6yNZKgU8gsA9GZVyKRJAXx5Boydor2U8=";
+    hash = "sha256-cWGMIdv/oYjKAbDGLk7unccDTazIgcF02bBUW/qpu4k=";
   };
 
-  mvnHash = "sha256-YmNYCLthi3Lw2N6igF/5fAOWh6kc8lXuqPfisow/7x4=";
+  mvnHash = "sha256-MK7pJvvViopP2byvRhOxUu0k7X3r7FyfTOCugK6Jlns=";
 
   strictDeps = true;
   __structuredAttrs = true;
