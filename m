From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysdl2: 0.9.17-unstable-2025-04-03 -> 0.9.17
Date: Sun, 24 Aug 2025 07:01:22 +0000
Message-ID: <436385.patch.074e872603a5@nixpkgs.nixlore.dev>
In-Reply-To: <436385@nixpkgs.nixlore.dev>
References: <436385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436385/commits/074e872603a58c2b7d027934317e66fdb6bd632e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index 41320ca8b5b8..f1393a6ccb68 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "pysdl2";
-  version = "0.9.17-unstable-2025-04-03";
+  version = "0.9.17";
   pyproject = true;
 
   pythonImportsCheck = [ "sdl2" ];
