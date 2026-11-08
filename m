From: "lorev" <lorenzopasqui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skribilo: add l0r3v as maintainer
Date: Sun, 08 Nov 2026 00:19:21 +0000
Message-ID: <584767.patch.336e082126e1@nixpkgs.nixlore.dev>
In-Reply-To: <584767@nixpkgs.nixlore.dev>
References: <584767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584767/commits/336e082126e1d0c467c60585ea5dfe16d6764104
X-GitHub-Login: l0r3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skribilo/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skribilo/package.nix b/pkgs/by-name/sk/skribilo/package.nix
index d3f638b5a1b8..112aa42ca688 100644
--- a/pkgs/by-name/sk/skribilo/package.nix
+++ b/pkgs/by-name/sk/skribilo/package.nix
@@ -20,7 +20,6 @@
   enableTex ? true,
   texliveSmall,
 }:
-
 let
   inherit (lib) optional;
 in
@@ -74,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
       conventions used in emails, Usenet and text.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ l0r3v ];
     platforms = lib.platforms.unix;
   };
 })
