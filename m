From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.9.7-unstable-2025-12-28 -> 4.9.9
Date: Sun, 22 Feb 2026 09:38:57 +0000
Message-ID: <492982.patch.23f36bd92d4e@nixpkgs.nixlore.dev>
In-Reply-To: <492982@nixpkgs.nixlore.dev>
References: <492982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492982/commits/23f36bd92d4e42456412a15344af549035c81db5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

https://github.com/quickemu-project/quickemu/releases/tag/4.9.9
https://github.com/quickemu-project/quickemu/releases/tag/4.9.8
---
 pkgs/by-name/qu/quickemu/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index b3d89964854b..c5193acab036 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -57,13 +57,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickemu";
-  version = "4.9.7-unstable-2025-12-28";
+  version = "4.9.9";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
-    rev = "7ea4e95508a7898bc63c3b5e1588066184d4c79b";
-    hash = "sha256-pj6YQc7e4I6XvGq/uGGq2z/UhAs3ZeKrsJd8oLWjauA=";
+    tag = finalAttrs.version;
+    hash = "sha256-HFq3oYz6KQcq3P92bTg2O5XFtZZcZBfiCOOJSfnV1ro=";
   };
 
   postPatch = ''
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       quickemu
 
     substituteInPlace quickemu \
-      --replace-fail 'readonly VERSION="4.9.8"' 'readonly VERSION="${finalAttrs.version}"'
+      --replace-fail 'readonly VERSION="4.9.9"' 'readonly VERSION="${finalAttrs.version}"'
   '';
 
   nativeBuildInputs = [
