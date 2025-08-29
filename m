From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pprintpp: 0.4.0-unstable-2022-05-31 -> 0.3.0
Date: Fri, 29 Aug 2025 22:53:18 +0000
Message-ID: <438415.patch.a0cb9acff861@nixpkgs.nixlore.dev>
In-Reply-To: <438415@nixpkgs.nixlore.dev>
References: <438415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438415/commits/a0cb9acff86132782ddd0fe66760d4df3c3796d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pprintpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pprintpp/default.nix b/pkgs/development/python-modules/pprintpp/default.nix
index d791e77972b9..49949b7cc5ff 100644
--- a/pkgs/development/python-modules/pprintpp/default.nix
+++ b/pkgs/development/python-modules/pprintpp/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pprintpp";
-  version = "0.4.0-unstable-2022-05-31";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
