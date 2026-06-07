From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.cheetah3: re-enable previously-disabled tests
Date: Sun, 07 Jun 2026 07:45:28 +0000
Message-ID: <529047.patch.86eee854e6db@nixpkgs.nixlore.dev>
In-Reply-To: <529047@nixpkgs.nixlore.dev>
References: <529047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529047/commits/86eee854e6db7f011a8eae0b06421818ce316a01
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cheetah3/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
index fea1a79f272f..2b7f46b2e646 100644
--- a/pkgs/development/python-modules/cheetah3/default.nix
+++ b/pkgs/development/python-modules/cheetah3/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  doCheck = false; # Circular dependency
-
   pythonImportsCheck = [ "Cheetah" ];
 
   meta = {
