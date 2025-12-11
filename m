From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.volkswagencarnet: 5.2.9 -> 5.3.0
Date: Thu, 11 Dec 2025 12:41:43 +0000
Message-ID: <469890.patch.7efa4cbe6864@nixpkgs.nixlore.dev>
In-Reply-To: <469890@nixpkgs.nixlore.dev>
References: <469890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469890/commits/7efa4cbe6864a14c8ae8178b6a0e25dbd182923f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/volkswagencarnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volkswagencarnet/default.nix b/pkgs/development/python-modules/volkswagencarnet/default.nix
index 73d534df1489..38a7f50ad77d 100644
--- a/pkgs/development/python-modules/volkswagencarnet/default.nix
+++ b/pkgs/development/python-modules/volkswagencarnet/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "volkswagencarnet";
-  version = "5.2.9";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "volkswagencarnet";
     tag = "v${version}";
-    hash = "sha256-rfWlb/R75vt4MNezHZLfFSfATr46Ek3srda0RMGLqko=";
+    hash = "sha256-LeCl9cQXqCidfJxQ57cnRW/M2R8qRmWQ4WyXDHbW/a4=";
   };
 
   postPatch = ''
