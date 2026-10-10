From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyupgrade: 3.21.2 -> 3.22.0
Date: Sat, 10 Oct 2026 15:12:45 +0000
Message-ID: <572519.patch.ac5326782620@nixpkgs.nixlore.dev>
In-Reply-To: <572519@nixpkgs.nixlore.dev>
References: <572519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572519/commits/ac5326782620aacc149ab971df2582fda72558a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyupgrade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
index b1e4744e31f0..e7342745bcdb 100644
--- a/pkgs/development/python-modules/pyupgrade/default.nix
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyupgrade";
-  version = "3.21.2";
+  version = "3.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "pyupgrade";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-u4iudzPhVuAOS9cL3z6FCVpWKJZHg7UGpe9aHnN7Byc=";
+    hash = "sha256-B3x1ykS+8gzaDIYb1f6locaHw/wBMdGfniEbthDdrL4=";
   };
 
   build-system = [ setuptools ];
