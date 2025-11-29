From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrefly: add versionProgramArg
Date: Sat, 29 Nov 2025 23:08:24 +0000
Message-ID: <466416.patch.54581206e95d@nixpkgs.nixlore.dev>
In-Reply-To: <466416@nixpkgs.nixlore.dev>
References: <466416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466416/commits/54581206e95dcedda4a7f84687b85e32b7b254c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f050ec84be987bae6e492704a6adda5b4f183c36)
---
 pkgs/by-name/py/pyrefly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index f4e731a685f0..19c7ac8c9a73 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ rust-jemalloc-sys ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
   # requires unstable rust features
