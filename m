From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lammps-mpi: 22Jul2025_update5 -> 30Sep2026
Date: Sat, 08 Aug 2026 07:43:59 +0000
Message-ID: <550416.patch.0778e83957c0@nixpkgs.nixlore.dev>
In-Reply-To: <550416@nixpkgs.nixlore.dev>
References: <550416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550416/commits/0778e83957c0f5e858dd388994f29abe1e052dab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index 45fd0092df2e..67f0acb1d783 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -55,7 +55,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "22Jul2025_update5";
+  version = "30Sep2026";
   pname = "lammps";
 
   __structuredAttrs = true;
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lammps";
     repo = "lammps";
     tag = "stable_${finalAttrs.version}";
-    hash = "sha256-kI4CubDgXwnDDeXNan88RzG+iGMJMnsqfpfhWtJFhAI=";
+    hash = "sha256-R/kCvvnZpifkdkM01qiTPSZySqmC4VBQvqvLmXSxUfE=";
   };
   preConfigure = ''
     cd cmake
