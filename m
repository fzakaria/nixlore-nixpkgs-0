From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak-config-cli: 6.4.0 -> 6.5.0
Date: Tue, 31 Mar 2026 01:36:57 +0000
Message-ID: <505158.patch.3a52d0a9b913@nixpkgs.nixlore.dev>
In-Reply-To: <505158@nixpkgs.nixlore.dev>
References: <505158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505158/commits/3a52d0a9b913a5266a3b85368e7609cdc1034922
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak-config-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak-config-cli/package.nix b/pkgs/by-name/ke/keycloak-config-cli/package.nix
index df21c7e3715f..4dec78f17dc0 100644
--- a/pkgs/by-name/ke/keycloak-config-cli/package.nix
+++ b/pkgs/by-name/ke/keycloak-config-cli/package.nix
@@ -8,16 +8,16 @@
 }:
 maven.buildMavenPackage rec {
   pname = "keycloak-config-cli";
-  version = "6.4.0";
+  version = "6.5.0";
 
   src = fetchFromGitHub {
     owner = "adorsys";
     repo = "keycloak-config-cli";
     tag = "v${version}";
-    hash = "sha256-Vg56Dz9U0eAJw+7u90MSZWmMIZttWYGXAwsXZsEfTj8=";
+    hash = "sha256-ZE5GYgh9iWheBt3VJEsNr7A6IzXKdmgdCyWnqqjBKrA=";
   };
 
-  mvnHash = "sha256-tdh8hRqGXI3zuwy55dC3La9dm2naqeCEZT4qcw37iDI=";
+  mvnHash = "sha256-LsSCNq4p8pQSunNtfphXdkwNS0sy+GgGb6GlNFLXlzI=";
 
   # Tests use MockServer which needs to bind to a local port
   __darwinAllowLocalNetworking = true;
