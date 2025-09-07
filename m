From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pescea: 1.0.12 -> 1.0.11
Date: Sun, 07 Sep 2025 04:36:54 +0000
Message-ID: <440820.patch.dbd74e7a84ab@nixpkgs.nixlore.dev>
In-Reply-To: <440820@nixpkgs.nixlore.dev>
References: <440820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440820/commits/dbd74e7a84ab9244bf520e54daaeec5e4e2493f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pescea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pescea/default.nix b/pkgs/development/python-modules/pescea/default.nix
index 41f0c0ca6165..e7bd7a855e92 100644
--- a/pkgs/development/python-modules/pescea/default.nix
+++ b/pkgs/development/python-modules/pescea/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "pescea";
-  version = "1.0.12";
+  version = "1.0.11";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
