From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.chex: remove unused input pythonOlder
Date: Tue, 22 Jul 2025 22:49:23 +0000
Message-ID: <427588.patch.317bd97b9b99@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588/commits/317bd97b9b990f700e18fb54be6e0119d848f1a9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chex/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index 2318bc14e71e..8ec1a28dd608 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -18,7 +18,6 @@
   cloudpickle,
   dm-tree,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
