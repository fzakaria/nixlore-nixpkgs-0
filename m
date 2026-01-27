From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] keycloak.plugins: match order to directory structure
Date: Tue, 27 Jan 2026 19:28:25 +0000
Message-ID: <484481.patch.9b0dafed5914@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/9b0dafed5914036a50c6e7a9af6422ef0769aa9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82a74da73b45c13d6e35bb40482e0527c5a267ae)
---
 pkgs/by-name/ke/keycloak/all-plugins.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index abeee8502f2f..acce6add7b7a 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -6,16 +6,16 @@
 }:
 
 {
-  scim-for-keycloak = callPackage ./scim-for-keycloak { };
-  scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi { };
+  keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
   keycloak-discord = callPackage ./keycloak-discord { };
+  keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
   keycloak-metrics-spi = callPackage ./keycloak-metrics-spi { };
-  keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
-  keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
-  keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
-  keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
   keycloak-orgs = callPackage ./keycloak-orgs { };
+  keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
+  keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
+  scim-for-keycloak = callPackage ./scim-for-keycloak { };
+  scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi { };
 
   # junixsocket provides Unix domain socket support for JDBC connections,
   # which is required for connecting to PostgreSQL via Unix socket.
