From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parametrize-from-file: 0.20.0 -> 0.21.0
Date: Sat, 09 May 2026 16:41:10 +0000
Message-ID: <518437.patch.227821fcf7a2@nixpkgs.nixlore.dev>
In-Reply-To: <518437@nixpkgs.nixlore.dev>
References: <518437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518437/commits/227821fcf7a238ba79b6d62379b0c8f3910c3364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parametrize-from-file/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parametrize-from-file/default.nix b/pkgs/development/python-modules/parametrize-from-file/default.nix
index c57aa21ffd47..5357b0b5bc4b 100644
--- a/pkgs/development/python-modules/parametrize-from-file/default.nix
+++ b/pkgs/development/python-modules/parametrize-from-file/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "parametrize-from-file";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "parametrize_from_file";
-    hash = "sha256-t4WLNDkC/ErBnOGK6FoYIfjoL/zF9MxPThJtGM1nUL4=";
+    hash = "sha256-keKsnkMyk9du7TGvJhZXP2EpLqOKkz8vxrRzWXyGg0U=";
   };
 
   # patch out coveralls since it doesn't provide us value
