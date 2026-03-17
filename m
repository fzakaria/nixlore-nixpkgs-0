From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pan-os-python: 1.12.4 -> 1.12.5
Date: Tue, 17 Mar 2026 00:16:31 +0000
Message-ID: <500567.patch.ec9a3692d021@nixpkgs.nixlore.dev>
In-Reply-To: <500567@nixpkgs.nixlore.dev>
References: <500567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500567/commits/ec9a3692d021b665eae35efeeb791e4800e6d357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pan-os-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pan-os-python/default.nix b/pkgs/development/python-modules/pan-os-python/default.nix
index d36e61a9312a..23b1f9e0f7fd 100644
--- a/pkgs/development/python-modules/pan-os-python/default.nix
+++ b/pkgs/development/python-modules/pan-os-python/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "pan-os-python";
-  version = "1.12.4";
+  version = "1.12.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pan_os_python";
     inherit version;
-    hash = "sha256-j7+FvpH5bfSEdMUMrCYREcJW2QLVRrq46oS+CUCtHfk=";
+    hash = "sha256-Zea0WMdFkZLEZi2aqU9woXFA3aAQBEYhf+D7s5ZaOro=";
   };
 
   postPatch = ''
