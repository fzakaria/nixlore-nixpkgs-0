From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diofant: 0.15.0 -> 0.16.0a2
Date: Fri, 22 May 2026 05:45:55 +0000
Message-ID: <522922.patch.6c0b65a6367a@nixpkgs.nixlore.dev>
In-Reply-To: <522922@nixpkgs.nixlore.dev>
References: <522922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522922/commits/6c0b65a6367a4f0cab9de9213e7ac6a2c601769d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diofant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index 5a4e475d7645..d82a59173032 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "diofant";
-  version = "0.15.0";
+  version = "0.16.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "diofant";
     repo = "diofant";
     tag = "v${version}";
-    hash = "sha256-uQvAYSURDhuAKcX0WVMk4y2ZXiiq0lPZct/7A5n5t34=";
+    hash = "sha256-zUa2Egbg3KO7d+50Tw3sypA19nABD7JZY4Ia0NcX2/0=";
   };
 
   build-system = [ setuptools-scm ];
