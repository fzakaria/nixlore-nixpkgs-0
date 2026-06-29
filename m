From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emborg: 1.42 -> 1.43
Date: Mon, 29 Jun 2026 12:46:07 +0000
Message-ID: <536642.patch.ccdc34c653fa@nixpkgs.nixlore.dev>
In-Reply-To: <536642@nixpkgs.nixlore.dev>
References: <536642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536642/commits/ccdc34c653fa460520c31cfa0c00cfca9faba6f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emborg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/emborg/default.nix b/pkgs/development/python-modules/emborg/default.nix
index 223613f55988..5ed8fe4e521f 100644
--- a/pkgs/development/python-modules/emborg/default.nix
+++ b/pkgs/development/python-modules/emborg/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "emborg";
-  version = "1.42";
+  version = "1.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "emborg";
     tag = "v${version}";
-    hash = "sha256-/xinm/Jz4JVmm0jioLAhkbBueZCM0ehgt4gsgE7hX6I=";
+    hash = "sha256-b/nzAkWFOGPqr/cMX38WIQaOz7n+9d6gtMIgtFAd+yY=";
   };
 
   nativeBuildInputs = [ flit-core ];
