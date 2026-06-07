From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 9.8.0 -> 9.9.0
Date: Sun, 07 Jun 2026 22:21:35 +0000
Message-ID: <529283.patch.dec607914a60@nixpkgs.nixlore.dev>
In-Reply-To: <529283@nixpkgs.nixlore.dev>
References: <529283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529283/commits/dec607914a6087e869bba86ca85db55b4107f4e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60d2d38d85d8b84162de214bb3558cd981bb21b5)
---
 pkgs/by-name/ca/calibre/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 6b642ce2b281..255cbfcf7484 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -40,16 +40,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.8.0";
+  version = "9.9.0";
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3dkWokb8gh4JPbrBsJ9dGy/IS1PfNrAU775qxo8CaO8=";
+    hash = "sha256-ozwoRlJThVLiFmaR0fXdfxLDTEF4935rQGLZ+MzwXLk=";
   };
 
   patches =
     let
-      debian-source = "ds+_0.10.5-1";
+      debian-source = "ds+_0.10.6-1";
       debian-tag = "${finalAttrs.version}+${debian-source}";
     in
     [
