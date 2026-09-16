From: "Ezri Zhu" <me@ezrizhu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] try: 0.2.0-unstable-2025-02-25 -> 0.2.1
Date: Wed, 16 Sep 2026 00:51:59 +0000
Message-ID: <563740.patch.3c08b96c3d43@nixpkgs.nixlore.dev>
In-Reply-To: <563740@nixpkgs.nixlore.dev>
References: <563740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563740/commits/3c08b96c3d434a0f9e282dda27d70651e3286e57
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/try/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
index 9a2eb560d82d..4d0bf4f43172 100644
--- a/pkgs/by-name/tr/try/package.nix
+++ b/pkgs/by-name/tr/try/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation {
   pname = "try";
-  version = "0.2.0-unstable-2025-02-25";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "binpash";
     repo = "try";
-    rev = "67052d8f20725f3cdc22ffaec33f7b7c14f1eb6b";
-    hash = "sha256-8mfCmqN50pRAeNTJUlRVrRQulWon4b2OL4Ug/ygBhB0=";
+    tag = "v0.2.1";
+    hash = "sha256-BWCe2oHRUmyLnVdh1BOsVXlmopvSH/N1ux2/YglK21Q=";
   };
 
   # skip TRY_REQUIRE_PROG as it detects executable dependencies by running it
@@ -57,9 +57,6 @@ stdenv.mkDerivation {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  preVersionCheck = ''
-    export version=0.2.0
-  '';
   versionCheckProgramArg = "-v";
 
   meta = {
