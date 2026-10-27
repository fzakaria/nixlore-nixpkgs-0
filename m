From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asap: 8.0.0 -> 8.0.1, drop OPNA2608 from meta.maintainers
Date: Tue, 27 Oct 2026 12:53:47 +0000
Message-ID: <579647.patch.f70d5ecb6c0a@nixpkgs.nixlore.dev>
In-Reply-To: <579647@nixpkgs.nixlore.dev>
References: <579647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579647/commits/f70d5ecb6c0ae9de17c14f1c2fe9a05e96d1b776
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/as/asap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asap/package.nix b/pkgs/by-name/as/asap/package.nix
index f33bae3557f3..cb8c20214b7a 100644
--- a/pkgs/by-name/as/asap/package.nix
+++ b/pkgs/by-name/as/asap/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "asap";
-  version = "8.0.0";
+  version = "8.0.1";
 
   src = fetchzip {
     url = "mirror://sourceforge/project/asap/asap/${finalAttrs.version}/asap-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lk43jknsPndQ3KIvTgJBYYG2hhVaUrq5CGyuH0qXHeo=";
+    hash = "sha256-EPTFsRXi1wEj2v2xsex0De50dxF+IMf+u5JrUtMSoOQ=";
   };
 
   outputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       music (*.sap, *.cmc, *.mpt, *.rmt, *.tmc, ...) on modern computers and
       mobile devices.
     '';
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
   };
