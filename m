From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-binance: 1.0.29 -> 1.0.34
Date: Sun, 01 Feb 2026 07:43:36 +0000
Message-ID: <485862.patch.43a3cd049dec@nixpkgs.nixlore.dev>
In-Reply-To: <485862@nixpkgs.nixlore.dev>
References: <485862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485862/commits/43a3cd049decf4dffefa6f83f28ecfbf65a9e320
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-binance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-binance/default.nix b/pkgs/development/python-modules/python-binance/default.nix
index a9f977aefab4..29905cfd5ac0 100644
--- a/pkgs/development/python-modules/python-binance/default.nix
+++ b/pkgs/development/python-modules/python-binance/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "python-binance";
-  version = "1.0.29";
+  version = "1.0.34";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "sammchardy";
     repo = "python-binance";
     tag = "v${version}";
-    hash = "sha256-Hqd6228k2j1BPzBBCRpdEp0rAGxZt00XPnzpCPlwIfg=";
+    hash = "sha256-afgEr82emFIiJGNrjGoU8MdiNKhZdn5B/LutmohE48M=";
   };
 
   build-system = [ setuptools ];
