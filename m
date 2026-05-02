From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimdoc-language-server: 0.1.2 -> 0.2.2
Date: Sat, 02 May 2026 14:36:00 +0000
Message-ID: <515888.patch.5947a751a53a@nixpkgs.nixlore.dev>
In-Reply-To: <515888@nixpkgs.nixlore.dev>
References: <515888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515888/commits/5947a751a53a4e24315d16fc95cf6614e7e6b22f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimdoc-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
index 696dba96ebd7..0d0b79b41805 100644
--- a/pkgs/by-name/vi/vimdoc-language-server/package.nix
+++ b/pkgs/by-name/vi/vimdoc-language-server/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vimdoc-language-server";
-  version = "0.1.2";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "barrettruth";
     repo = "vimdoc-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Uy9RUauRf9IjfykjrLRviKaMNX2fpmSdA/bvkYqgQY=";
+    hash = "sha256-iLNRJlQbhaz9zm+XWlck1bzkMj/tP7uN2PixNy+wZpo=";
   };
 
-  cargoHash = "sha256-319K2fD8ae+MWgvNhmhgrD6syCDkO2FMgXr8z45CMr4=";
+  cargoHash = "sha256-g0YlVcWOdQvgEKZvfusNn0ZVZYOgKeHp0G8OQ96BDn0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
