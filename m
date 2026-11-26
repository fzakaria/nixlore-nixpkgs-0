From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.8.3 -> 0.9.0
Date: Thu, 26 Nov 2026 16:46:35 +0000
Message-ID: <593715.patch.cc6f32bacfd0@nixpkgs.nixlore.dev>
In-Reply-To: <593715@nixpkgs.nixlore.dev>
References: <593715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593715/commits/cc6f32bacfd0b898b5a610096510061aa2a091be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ziglint repo changed owners since the last
release so this points to the new repo from
baskingspot

(cherry picked from commit 0743a637235c1a7cb52a60886b7ac5067d446e9d)
---
 pkgs/by-name/zi/ziglint/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index da2427768b69..62ec19c7fe37 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.8.3";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
-    owner = "rockorager";
+    owner = "baskingspot";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kU3PLO1389E+OYvTYJZbsB2QuU84axAlegFldfU/6qU=";
+    hash = "sha256-urHoWp+Nn1CBTlnfMGKMm9LAGYpmpUB3tIhB7qF9sdw=";
   };
 
   postPatch = ''
@@ -37,9 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
-    homepage = "https://github.com/rockorager/ziglint";
+    homepage = "https://github.com/baskingspot/ziglint";
     description = "Linter for Zig source code";
-    changelog = "https://github.com/rockorager/ziglint/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/baskingspot/ziglint/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xqtc161 ];
     mainProgram = "ziglint";
