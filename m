From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] keycloak.plugins: use tag instead of rev
Date: Sun, 01 Feb 2026 20:33:01 +0000
Message-ID: <486021.patch.b73b32f73ab6@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/b73b32f73ab61256ceede8fdd0222a3d18b1f0f1
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit 7b6ad04342f34d551aeae3a08e9fe7919d0f419c)
---
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix           | 2 +-
 .../ke/keycloak/keycloak-remember-me-authenticator/default.nix  | 2 +-
 .../ke/keycloak/scim-keycloak-user-storage-spi/default.nix      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index be305b2ffd15..7e43e863d8bb 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -11,7 +11,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "wadahiro";
     repo = "keycloak-discord";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-BA7x28k/aMI3VPQmEgNhKD9N34DdYqadAD/m4cxLSYg=";
   };
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
index a0e810f7ade2..bfca258c77d6 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
@@ -10,7 +10,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "Herdo";
     repo = "keycloak-remember-me-authenticator";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-zIFWbv02wbf3D6Weyc8N4YM+fFFxnve0ti5yS52KN3c=";
   };
 
diff --git a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
index 3be683858f69..63ce83c62778 100644
--- a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
+++ b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
@@ -10,7 +10,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "justin-stephenson";
     repo = "scim-keycloak-user-storage-spi";
-    rev = version;
+    tag = version;
     hash = "sha256-xEnYblL5lxs1pebxGy4pXiZrMJT0KwIZqB4dztRyz/A=";
   };
 
