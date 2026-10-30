From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lammps: remove the pylammps module
Date: Fri, 30 Oct 2026 07:24:25 +0000
Message-ID: <580820.patch.489391a12657@nixpkgs.nixlore.dev>
In-Reply-To: <580820@nixpkgs.nixlore.dev>
References: <580820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580820/commits/489391a12657339b0f57aa4f356f9e7080b9982a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in the 30Sep2026_update1 version bump, and was deprecated since
at least 2024, see:
https://github.com/lammps/lammps/issues/4328#issuecomment-2358756694
---
 pkgs/development/python-modules/lammps/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/lammps/default.nix b/pkgs/development/python-modules/lammps/default.nix
index b28d3bd88a9e..362e5a8790cd 100644
--- a/pkgs/development/python-modules/lammps/default.nix
+++ b/pkgs/development/python-modules/lammps/default.nix
@@ -31,7 +31,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [
     "lammps"
-    "lammps.pylammps"
   ];
 
   # We could potentially run other examples, but some of them are so old that
