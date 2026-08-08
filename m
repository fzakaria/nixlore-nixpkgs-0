From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lammps: remove unused arguments
Date: Sat, 08 Aug 2026 07:52:03 +0000
Message-ID: <550417.patch.52fefddc702a@nixpkgs.nixlore.dev>
In-Reply-To: <550417@nixpkgs.nixlore.dev>
References: <550417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550417/commits/52fefddc702a4487050f887b95126f8f610a1a21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index 4a6547d218d3..c547c82bcc66 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -8,9 +8,7 @@
   blas,
   lapack,
   python3,
-  mpich,
   cmake,
-  autoAddDriverRunpath,
   pkg-config,
   # Available list of packages can be found near here:
   #
