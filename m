From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pan-os-python: 1.12.3 -> 1.12.4
Date: Sat, 28 Feb 2026 19:45:56 +0000
Message-ID: <495291.patch.b99db2e4d67b@nixpkgs.nixlore.dev>
In-Reply-To: <495291@nixpkgs.nixlore.dev>
References: <495291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495291/commits/b99db2e4d67ba976b61ebf3096c5d803039aa491
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pan-os-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pan-os-python/default.nix b/pkgs/development/python-modules/pan-os-python/default.nix
index e4f79008a8d8..d36e61a9312a 100644
--- a/pkgs/development/python-modules/pan-os-python/default.nix
+++ b/pkgs/development/python-modules/pan-os-python/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "pan-os-python";
-  version = "1.12.3";
+  version = "1.12.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pan_os_python";
     inherit version;
-    hash = "sha256-b3jHu//GX031UbApDzYjCUXpI5MOdHwk9mXVymsFttk=";
+    hash = "sha256-j7+FvpH5bfSEdMUMrCYREcJW2QLVRrq46oS+CUCtHfk=";
   };
 
   postPatch = ''
