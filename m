From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyppmd: 1.1.1 -> 1.3.1
Date: Wed, 27 Aug 2025 18:02:25 +0000
Message-ID: <437606.patch.cb5cf5186501@nixpkgs.nixlore.dev>
In-Reply-To: <437606@nixpkgs.nixlore.dev>
References: <437606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437606/commits/cb5cf5186501bc1963e375526224bed74c1658d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyppmd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index 477e27afa854..9a80f7fbb2d0 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyppmd";
-  version = "1.1.1";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "miurahr";
     repo = "pyppmd";
     tag = "v${version}";
-    hash = "sha256-0t1vyVMtmhb38C2teJ/Lq7dx4usm4Bzx+k7Zalf/nXE=";
+    hash = "sha256-nry9MbyzU4blv7DQn8MV6/5694d7CFAWmZc27YKUw6g=";
   };
 
   build-system = [
