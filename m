From: "Alexander Johansen" <alex@alejoh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ntrviewer-hr: format using treefmt
Date: Sat, 06 Sep 2025 23:57:03 +0000
Message-ID: <440787.patch.ee40362eff04@nixpkgs.nixlore.dev>
In-Reply-To: <440787@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787/commits/ee40362eff0456ca054a0e532b8fe1d27fd4240f
X-GitHub-Login: alejoheu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntrviewer-hr/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
index 1b9148aefcaa..dda95f50f97c 100644
--- a/pkgs/by-name/nt/ntrviewer-hr/package.nix
+++ b/pkgs/by-name/nt/ntrviewer-hr/package.nix
@@ -1,4 +1,5 @@
-{ callPackage,
+{
+  callPackage,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -13,7 +14,7 @@
   lcms,
   libunwind,
   shaderc,
-  nasm
+  nasm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
