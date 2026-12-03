From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustywind: 0.28.0 -> 0.29.0
Date: Thu, 03 Dec 2026 08:07:32 +0000
Message-ID: <596958.patch.36e9026df2f3@nixpkgs.nixlore.dev>
In-Reply-To: <596958@nixpkgs.nixlore.dev>
References: <596958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596958/commits/36e9026df2f3150d7dbc4b22b48c4dd82897c1ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a61346a816ce7cbb15f534a81d0c487014892efa)
---
 pkgs/by-name/ru/rustywind/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustywind/package.nix b/pkgs/by-name/ru/rustywind/package.nix
index ae7b124c5a9d..b77518b59ad9 100644
--- a/pkgs/by-name/ru/rustywind/package.nix
+++ b/pkgs/by-name/ru/rustywind/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustywind";
-  version = "0.28.0";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "avencera";
     repo = "rustywind";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHZF/ftJqeKvjgaYUY8KNOkq7MBguPi2yXyrb1V91M8=";
+    hash = "sha256-R0B73wVfEK3zDg9NCmzivZnPifppbHL8nIC3A6W8Pg8=";
   };
 
-  cargoHash = "sha256-A2bD4uXU4/9uMJjCHc83dfFVqjn/zgjZ31gDWiAhFVk=";
+  cargoHash = "sha256-EN78SQoDjGn2TkLH03hGP95mjzsVsFhikKcG90zinJ4=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
