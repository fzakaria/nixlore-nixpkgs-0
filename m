From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dvc-ssh: 4.2.2 -> 4.3.0
Date: Wed, 27 May 2026 04:35:31 +0000
Message-ID: <524686.patch.63af74e43b2b@nixpkgs.nixlore.dev>
In-Reply-To: <524686@nixpkgs.nixlore.dev>
References: <524686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524686/commits/63af74e43b2bbb397a1cc714d48a991d3ed07659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-ssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-ssh/default.nix b/pkgs/development/python-modules/dvc-ssh/default.nix
index 85c58dff073a..4f4073e87714 100644
--- a/pkgs/development/python-modules/dvc-ssh/default.nix
+++ b/pkgs/development/python-modules/dvc-ssh/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dvc-ssh";
-  version = "4.2.2";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "dvc_ssh";
     inherit (finalAttrs) version;
-    hash = "sha256-T6yTLF8ivZRE2H1Oez/9bAnMjlbZjrPG1LRDAdNTUBc=";
+    hash = "sha256-NgfzEZW5WmDaP85apROMvITy545CHse9z94xC/Jw9OA=";
   };
 
   pythonRemoveDeps = [
