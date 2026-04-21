From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.harlequin-postgres: 1.3.0 -> 1.3.1
Date: Tue, 21 Apr 2026 19:06:21 +0000
Message-ID: <512164.patch.da75c3d6f94f@nixpkgs.nixlore.dev>
In-Reply-To: <512164@nixpkgs.nixlore.dev>
References: <512164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512164/commits/da75c3d6f94f291e98dee6f0b86fabe94b070a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/harlequin-postgres/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/harlequin-postgres/default.nix b/pkgs/development/python-modules/harlequin-postgres/default.nix
index df86761b13a2..84dc8b5d795d 100644
--- a/pkgs/development/python-modules/harlequin-postgres/default.nix
+++ b/pkgs/development/python-modules/harlequin-postgres/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "harlequin-postgres";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "harlequin_postgres";
     inherit version;
-    hash = "sha256-01MllGk8dFeWtbpENCGGYs4/nlq7aLLkFZqCXGLrN4s=";
+    hash = "sha256-Jdy3PpfN+xfDvP3DFGQYqY/xHOaPalH7GyUyLqydUiM=";
   };
 
   build-system = [
