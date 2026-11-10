From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pv: add maintainer evanwporter
Date: Tue, 10 Nov 2026 00:53:51 +0000
Message-ID: <585813.patch.15dde433093f@nixpkgs.nixlore.dev>
In-Reply-To: <585813@nixpkgs.nixlore.dev>
References: <585813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585813/commits/15dde433093f6029dff924d802d25287eeeb4ac5
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pv/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pv/package.nix b/pkgs/by-name/pv/pv/package.nix
index 0435efca3709..ba5c5f71bdd4 100644
--- a/pkgs/by-name/pv/pv/package.nix
+++ b/pkgs/by-name/pv/pv/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   nixosTests,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "pv";
   version = "1.12.7";
@@ -21,7 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.ivarch.com/programs/pv.shtml";
     description = "Tool for monitoring the progress of data through a pipeline";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      evanwporter
+    ];
     platforms = lib.platforms.all;
     mainProgram = "pv";
   };
