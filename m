From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.molecule: 26.8.0 -> 26.11.1
Date: Wed, 12 Aug 2026 12:48:36 +0000
Message-ID: <551871.patch.6bb859c21275@nixpkgs.nixlore.dev>
In-Reply-To: <551871@nixpkgs.nixlore.dev>
References: <551871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551871/commits/6bb859c212757ea950be347f878a1435809317e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index 89ec916c4d65..0f9ced6ba7e5 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage rec {
   pname = "molecule";
-  version = "26.8.0";
+  version = "26.11.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UGoKBBZoP05ASkLOjFapgM2Tt8gCJYIiwalzaw9Ow3w=";
+    hash = "sha256-NANfKFLxwEYVOQUewd0jmEksHk83C6UHuBp4HzIuQUc=";
   };
 
   nativeBuildInputs = [
