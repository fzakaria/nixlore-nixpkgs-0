From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.21.2 -> 0.22.0
Date: Mon, 23 Nov 2026 08:41:38 +0000
Message-ID: <592021.patch.1abf2d278896@nixpkgs.nixlore.dev>
In-Reply-To: <592021@nixpkgs.nixlore.dev>
References: <592021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592021/commits/1abf2d2788962a1ef936aa75306b03fe3dda061e
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dandavison/delta/compare/0.21.2...0.22.0
Changelog: https://github.com/dandavison/delta/releases/tag/0.22.0

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/de/delta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 4c5627a0c650..4641d4906185 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.21.2";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-Fnhz+ionnfZEu6TojirLUo1JareRQpy1ZSCSwX/OFYA=";
+    hash = "sha256-3xaTEa0M6AZTXtzRcDL743gY4Aws3sJk0Idtw3K+5xw=";
   };
 
-  cargoHash = "sha256-RH36qLMoAySdChGuUn5bXXzHdAYETLBAi+5dp8XWI6o=";
+  cargoHash = "sha256-3RfcS7A1RwMwc0inqn4aTpju+cU9u03qAPWzc7iIDTI=";
 
   nativeBuildInputs = [
     installShellFiles
