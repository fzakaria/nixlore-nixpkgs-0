From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celf: fix version, update license, remove name
Date: Sat, 31 Jan 2026 21:22:57 +0000
Message-ID: <485733.patch.a6aa107ed6b5@nixpkgs.nixlore.dev>
In-Reply-To: <485733@nixpkgs.nixlore.dev>
References: <485733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485733/commits/a6aa107ed6b56103cbdfac4ce7f506d98489323f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celf/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/celf/package.nix b/pkgs/by-name/ce/celf/package.nix
index 2d564f4bccb4..678993b613c9 100644
--- a/pkgs/by-name/ce/celf/package.nix
+++ b/pkgs/by-name/ce/celf/package.nix
@@ -5,10 +5,9 @@
   smlnj,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "celf";
-  pversion = "2013-07-25";
-  name = "celf-${pversion}";
+  version = "2.9.3-unstable-2013-07-25";
 
   src = fetchFromGitHub {
     owner = "clf";
@@ -35,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Linear logic programming system";
     mainProgram = "celf";
     homepage = "https://github.com/clf/celf";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ bcdarwin ];
     platforms = lib.platforms.unix;
   };
