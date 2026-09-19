From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-json-languageserver: 1.136.1 -> 1.138.0
Date: Sat, 19 Sep 2026 10:24:46 +0000
Message-ID: <564874.patch.1d2cdb34a6e1@nixpkgs.nixlore.dev>
In-Reply-To: <564874@nixpkgs.nixlore.dev>
References: <564874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564874/commits/1d2cdb34a6e12e2dd018bd3be8c721e98e5a89bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-json-languageserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
index cc719b0122cf..a1835b9a79e1 100644
--- a/pkgs/by-name/vs/vscode-json-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
@@ -9,18 +9,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vscode-json-languageserver";
-  version = "1.136.1";
+  version = "1.138.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-Y6FRttdpn353w/ykJbaE+NjM1NfXQewl9Fgux7m10lk=";
+    hash = "sha256-PQqCs0tXjwEMjvHCuIRO6lc4ih2vISMrtXZrgl4Jypg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/extensions/json-language-features/server";
 
-  npmDepsHash = "sha256-kVZ7pnC/3m0I1jwuN3Ad6carWpj+O7IYnRZ3cx5W00g=";
+  npmDepsHash = "sha256-4VqxQYvCaKemc/Tr99bu47PHfmjCJ/KfljMn4bAydog=";
 
   __structuredAttrs = true;
 
