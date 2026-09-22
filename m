From: "Tobias Poschwatta" <poschwatta@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurm: 25.11.6 -> 25.11.8
Date: Tue, 22 Sep 2026 14:14:16 +0000
Message-ID: <565865.patch.8b1391058f07@nixpkgs.nixlore.dev>
In-Reply-To: <565865@nixpkgs.nixlore.dev>
References: <565865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565865/commits/8b1391058f07080415eda1e1521928f5a0b51e20
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes several CVEs, for release notes see:
https://github.com/SchedMD/slurm/releases#release-slurm-25-11-8-1

Not-cherry-picked-because: slurm-26.05 in unstable still too buggy
---
 pkgs/by-name/sl/slurm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index da347b5a949e..db885d6add82 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -42,7 +42,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slurm";
-  version = "25-11-6-1";
+  version = "25-11-8-1";
 
   # N.B. We use github release tags instead of https://www.schedmd.com/downloads.php
   # because the latter does not keep older releases.
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "slurm";
     # The release tags use - instead of .
     rev = "slurm-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-8Op/HP0v+cqhdPP6ZLmw+e/SSlFUznydD2pHpqr6kfU=";
+    hash = "sha256-gZN9VvB+/xYTSxp2p5nr1S/XIkGqyWUfftuumCvhW/4=";
   };
 
   outputs = [
