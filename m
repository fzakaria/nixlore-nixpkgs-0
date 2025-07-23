From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-workstation: 17.6.3 -> 17.6.4
Date: Wed, 23 Jul 2025 16:56:26 +0000
Message-ID: <427802.patch.a5ce3f388e43@nixpkgs.nixlore.dev>
In-Reply-To: <427802@nixpkgs.nixlore.dev>
References: <427802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427802/commits/a5ce3f388e43ed09edcb2c1b446034ce273ce5db
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dafc39e986e9bcf03ac72bf97dc3aeb3790c08c6)
---
 pkgs/by-name/vm/vmware-workstation/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 2f8a60403087..d6dca091dd45 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -35,8 +35,8 @@
 
 let
   # base - versions
-  version = "17.6.3";
-  build = "24583834";
+  version = "17.6.4";
+  build = "24832109";
 
   # macOS - versions
   unlockerVersion = "3.0.5";
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
   src = requireFile {
     name = "VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
     url = "https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware%20Workstation%20Pro&freeDownloads=true";
-    hash = "sha256-eVdZF3KN7UxtC4n0q2qBvpp3PADuto0dEqwNsSVHjuA=";
+    hash = "sha256-ZPv7rqzEiGVGgRQ2Kiu6rekRDMnoe8O9k4OWun8Zqb0=";
   };
 
   unpackPhase = ''
