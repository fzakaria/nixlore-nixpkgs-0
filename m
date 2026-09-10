From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resonarium: 0.1.0 -> 0.1.1
Date: Thu, 10 Sep 2026 11:12:19 +0000
Message-ID: <561887.patch.07e99535c45d@nixpkgs.nixlore.dev>
In-Reply-To: <561887@nixpkgs.nixlore.dev>
References: <561887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561887/commits/07e99535c45d7b4bcbb8800e00fd4684a35b2c6c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resonarium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resonarium/package.nix b/pkgs/by-name/re/resonarium/package.nix
index 051c7136a3e5..bb34247ed7eb 100644
--- a/pkgs/by-name/re/resonarium/package.nix
+++ b/pkgs/by-name/re/resonarium/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "resonarium";
-  version = "0.1.0";
+  version = "0.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "resonarium";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-QR1EUCv7Mg52AEtfZikhnprUpPnTc/YPEssFnimfaPA=";
+    hash = "sha256-E9ppeXyjRuPQYVmOMnd3l95qAjDBvllbr4sVNsSyH8c=";
   };
 
   strictDeps = true;
