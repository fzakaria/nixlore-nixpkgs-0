From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-youtube: 1.4.1 -> 1.5.0
Date: Sun, 05 Apr 2026 10:24:20 +0000
Message-ID: <506915.patch.c90338a363ee@nixpkgs.nixlore.dev>
In-Reply-To: <506915@nixpkgs.nixlore.dev>
References: <506915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506915/commits/c90338a363eef52a08b93c1e0c1798a33d76e7b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-youtube/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix b/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
index 4faa9897d285..483039242df6 100644
--- a/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-youtube";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
 
   nativeBuildInputs = [ flit-core ];
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "sphinx-contrib";
     repo = "youtube";
     tag = "v${version}";
-    hash = "sha256-XuOfZ77tg9akmgTuMQN20OhgkFbn/6YzT46vpTsXxC8=";
+    hash = "sha256-vzF1SC4fUIeR0OYesOq60eWjlX+N+YYA/h7mNfxWEtk=";
   };
 
   propagatedBuildInputs = [
