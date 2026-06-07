From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ueransim: 3.2.8 -> 3.3.0
Date: Sun, 07 Jun 2026 20:34:00 +0000
Message-ID: <529247.patch.06027eae4cb1@nixpkgs.nixlore.dev>
In-Reply-To: <529247@nixpkgs.nixlore.dev>
References: <529247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529247/commits/06027eae4cb1dcaa809c7ff9a053c1f1a5f34fbc
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/ueransim/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ue/ueransim/package.nix b/pkgs/by-name/ue/ueransim/package.nix
index 54134d920615..fc273bc34371 100644
--- a/pkgs/by-name/ue/ueransim/package.nix
+++ b/pkgs/by-name/ue/ueransim/package.nix
@@ -4,7 +4,6 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
-  fetchpatch,
   lksctp-tools,
   iproute2,
   nix-update-script,
@@ -12,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ueransim";
-  version = "3.2.8";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "aligungr";
     repo = "ueransim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dnFGPEgnmbx+ehfeas1Imv8G7s8snd7P2h70E3PtmuY=";
+    hash = "sha256-lTo/XYkRddyNdOpNO7MIAwq5mKMHDarCVzXjDomeXec=";
   };
 
   nativeBuildInputs = [
