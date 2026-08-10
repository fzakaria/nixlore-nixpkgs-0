From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlab-git-core: 0.54.0 -> 0.54.1
Date: Mon, 10 Aug 2026 12:21:28 +0000
Message-ID: <551112.patch.4010a7cd85b2@nixpkgs.nixlore.dev>
In-Reply-To: <551112@nixpkgs.nixlore.dev>
References: <551112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551112/commits/4010a7cd85b214a13fc4f30e243f8aead6a72497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyterlab-git-core/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-git-core/default.nix b/pkgs/development/python-modules/jupyterlab-git-core/default.nix
index 087b6e42e175..6ad26c68f29c 100644
--- a/pkgs/development/python-modules/jupyterlab-git-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-git-core/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "jupyterlab-git-core";
-  version = "0.54.0";
+  version = "0.54.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlab";
     repo = "jupyterlab-git";
     tag = "v${version}";
-    hash = "sha256-oTXvugfBay2cmRDu4yo6eFm3qGal3wgxc83dFeKs5Gw=";
+    hash = "sha256-huVsVpMgsSrrIvsu4dvmbOoRxGDlM2rkBy6hsZSw1as=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   offlineCache = yarn-berry_3.fetchYarnBerryDeps {
     inherit src;
-    hash = "sha256-gJvrR/4Ov9jHjhPtlqYe9ZfMYOd2WtGQdbDGv/JikJA=";
+    hash = "sha256-+Dz3qQcSYDiuFsOKbmRmdFE4LCGXVL4jkusH+IfU28E=";
   };
 
   preBuild = ''
