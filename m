From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vtk: 9.5.1 -> 9.5.2
Date: Sun, 28 Sep 2025 06:54:54 +0000
Message-ID: <446840.patch.fd8627927d91@nixpkgs.nixlore.dev>
In-Reply-To: <446840@nixpkgs.nixlore.dev>
References: <446840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446840/commits/fd8627927d915f91d4f227c87fecefc2152631c5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.kitware.com/vtk/vtk/-/compare/v9.5.1...v9.5.2
Changelog: https://docs.vtk.org/en/latest/release_details/9.5.html#id14
---
 pkgs/development/libraries/vtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
index 1d7779db9ca5..43a54152f3da 100644
--- a/pkgs/development/libraries/vtk/default.nix
+++ b/pkgs/development/libraries/vtk/default.nix
@@ -7,7 +7,7 @@ let
 in
 {
   vtk_9_5 = mkVtk {
-    version = "9.5.1";
-    sourceSha256 = "sha256-FEQ2YcewldBbTjdvs/QGE/Fz40/J1GWCNOnsHWJKYY8=";
+    version = "9.5.2";
+    sourceSha256 = "sha256-zuZLmNJw/3MC2vHvE0WN/11awey0XUdyODX399ViyYk=";
   };
 }
