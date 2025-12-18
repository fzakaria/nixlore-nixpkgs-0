From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nodePackages.grunt-cli: drop
Date: Thu, 18 Dec 2025 15:15:51 +0000
Message-ID: <472069.patch.158fc4d1067c@nixpkgs.nixlore.dev>
In-Reply-To: <472069@nixpkgs.nixlore.dev>
References: <472069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472069/commits/158fc4d1067c7e825fc9803a981e3acc2f4845fa
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix        | 1 +
 pkgs/development/node-packages/main-programs.nix  | 1 -
 pkgs/development/node-packages/node-packages.json | 1 -
 3 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 9cb5a2685750..faf60bfc8526 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -192,6 +192,7 @@ mapAliases {
   inherit (pkgs) graphite-cli; # added 2024-01-25
   inherit (pkgs) graphql-language-service-cli; # added 2025-03-17
   inherit (pkgs) graphqurl; # added 2023-08-19
+  inherit (pkgs) grunt-cli; # added 2025-12-29
   gtop = pkgs.gtop; # added 2023-07-31
   gulp = self.gulp-cli; # Added 2025-11-04
   he = throw "'he' has been removed because it was unmaintained upstream"; # Added 2025-11-14
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index 9b9f1484f26d..dfa8fb93794a 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -5,6 +5,5 @@
 
   # Packages that provide a single executable.
   "@angular/cli" = "ng";
-  aws-cdk = "cdk";
   gulp-cli = "gulp";
 }
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 46b3f6a85d37..e25e01ee4200 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -13,7 +13,6 @@
 , "dotenv-vault"
 , "elasticdump"
 , "esy"
-, "grunt-cli"
 , "gulp-cli"
 , "js-yaml"
 , "lcov-result-merger"
