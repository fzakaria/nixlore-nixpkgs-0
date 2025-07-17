From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fenics-dolfinx: disable test test_cube_distance
Date: Thu, 17 Jul 2025 22:00:18 +0000
Message-ID: <426219.patch.2e79bb876648@nixpkgs.nixlore.dev>
In-Reply-To: <426219@nixpkgs.nixlore.dev>
References: <426219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426219/commits/2e79bb876648c02bed2bcfb001b208d83fc6c2d4
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fenics-dolfinx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
index ffb5ead74482..158cf7dec173 100644
--- a/pkgs/development/python-modules/fenics-dolfinx/default.nix
+++ b/pkgs/development/python-modules/fenics-dolfinx/default.nix
@@ -126,6 +126,8 @@ buildPythonPackage rec {
     # require cffi<1.17
     "test_cffi_expression"
     "test_hexahedron_mesh"
+    # https://github.com/FEniCS/dolfinx/issues/1104
+    "test_cube_distance"
   ];
 
   passthru = {
