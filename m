From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] keycloak.plugins: use tag instead of rev
Date: Tue, 27 Jan 2026 19:28:21 +0000
Message-ID: <484481.patch.fa37d93a3b13@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/fa37d93a3b13c581b9a242bfa9d8d7b47514b891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d553e9aee4ae3c559d1fcb6396aee64e67e428d9)
---
 .../ke/keycloak/keycloak-restrict-client-auth/default.nix       | 2 +-
 pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
index 2e02a2c1b1e9..433929ed3801 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
@@ -11,7 +11,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "sventorben";
     repo = "keycloak-restrict-client-auth";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-nQ2AwXhSUu5RY/BbxXE2OXgEb7Zf6FfrGP5tfbgAXk8=";
   };
 
diff --git a/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix b/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
index 2d873fa51f41..0e383a47f89f 100644
--- a/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
+++ b/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
@@ -11,7 +11,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "Captain-P-Goldfish";
     repo = "scim-for-keycloak";
-    rev = version;
+    tag = version;
     hash = "sha256-kHjCVkcD8C0tIaMExDlyQmcWMhypisR1nyG93laB8WU=";
   };
 
