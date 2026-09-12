From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpi: 5.0.10 -> 5.0.11
Date: Sat, 12 Sep 2026 12:34:36 +0000
Message-ID: <562579.patch.6d7da008fe3a@nixpkgs.nixlore.dev>
In-Reply-To: <562579@nixpkgs.nixlore.dev>
References: <562579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562579/commits/6d7da008fe3a3e5be1c3bb991c05bbc03dd0d648
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmpi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 66f58919896c..4f809f56094f 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -45,11 +45,11 @@ assert cudaSupport -> !rocmSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmpi";
-  version = "5.0.10";
+  version = "5.0.11";
 
   src = fetchurl {
     url = "https://www.open-mpi.org/software/ompi/v${lib.versions.majorMinor finalAttrs.version}/downloads/openmpi-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-Cs7MT8IY5d69vLikHRgsaw8dKTkwFe12OyqR1dc3TMY=";
+    sha256 = "sha256-cfQk150IotqRWeOrK9xGcgRXVgLCdE1E0aqYJ7xVvY4=";
   };
 
   postPatch = ''
