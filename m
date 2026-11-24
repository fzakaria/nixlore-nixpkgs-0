From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurm: 26-05-6-1 -> 26-11-0-1
Date: Tue, 24 Nov 2026 22:32:19 +0000
Message-ID: <592719.patch.6518be216b12@nixpkgs.nixlore.dev>
In-Reply-To: <592719@nixpkgs.nixlore.dev>
References: <592719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592719/commits/6518be216b122897f90e1c528d4c31165ee70ca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index 9366df6e036a..1ae601b8b9eb 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -45,7 +45,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slurm";
-  version = "26-05-6-1";
+  version = "26-11-0-1";
 
   # N.B. We use github release tags instead of https://www.schedmd.com/downloads.php
   # because the latter does not keep older releases.
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "slurm";
     # The release tags use - instead of .
     tag = "slurm-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-4ccCnZ/fQhEXS8pDLxsHbM6YGHj8135bad67y18INOc=";
+    hash = "sha256-ZEol4naJcbpHqQYNQPuAIKKCvCMDToRFIPe48FybxoA=";
   };
 
   outputs = [
