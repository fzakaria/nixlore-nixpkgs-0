From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.brax: 0.12.4 -> 0.13.0
Date: Fri, 15 Aug 2025 08:36:31 +0000
Message-ID: <433936.patch.f8a79636d3d2@nixpkgs.nixlore.dev>
In-Reply-To: <433936@nixpkgs.nixlore.dev>
References: <433936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433936/commits/f8a79636d3d2836ff977a4061e1668bf5caddb24
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/brax/compare/v0.12.4...v0.13.0
---
 pkgs/development/python-modules/brax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
index 7d67df371c1f..11b4ac0dc9c6 100644
--- a/pkgs/development/python-modules/brax/default.nix
+++ b/pkgs/development/python-modules/brax/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "brax";
-  version = "0.12.4";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "brax";
     tag = "v${version}";
-    hash = "sha256-/eb0WjMzHwD1tjTyZ2fb2dzvGrWnyOLcVLOx4BeKvqk=";
+    hash = "sha256-mSFbFzSrfAvAE6y7atUeucUkpp/20KP70j5xPm/xvB0=";
   };
 
   build-system = [
