From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.harlequin-postgres: 1.3.1 -> 1.6.0
Date: Wed, 02 Sep 2026 07:46:17 +0000
Message-ID: <559033.patch.86a2e16fc11a@nixpkgs.nixlore.dev>
In-Reply-To: <559033@nixpkgs.nixlore.dev>
References: <559033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559033/commits/86a2e16fc11a13ed291cdab2e799519028e8c364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/harlequin-postgres/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/harlequin-postgres/default.nix b/pkgs/development/python-modules/harlequin-postgres/default.nix
index 84dc8b5d795d..7a60b2277ac4 100644
--- a/pkgs/development/python-modules/harlequin-postgres/default.nix
+++ b/pkgs/development/python-modules/harlequin-postgres/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "harlequin-postgres";
-  version = "1.3.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "harlequin_postgres";
     inherit version;
-    hash = "sha256-Jdy3PpfN+xfDvP3DFGQYqY/xHOaPalH7GyUyLqydUiM=";
+    hash = "sha256-SGCJBPgWIkk/8k9wW5Re5P+Vx7MV1cn8gdkFggS8IQQ=";
   };
 
   build-system = [
