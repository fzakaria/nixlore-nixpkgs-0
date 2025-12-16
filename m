From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.watermark: 2.5.0 -> 2.5.1
Date: Tue, 16 Dec 2025 08:17:05 +0000
Message-ID: <471283.patch.2dc608d83ac0@nixpkgs.nixlore.dev>
In-Reply-To: <471283@nixpkgs.nixlore.dev>
References: <471283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471283/commits/2dc608d83ac07a3e3568722cb1d7d2e4d4617431
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watermark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/watermark/default.nix b/pkgs/development/python-modules/watermark/default.nix
index 4a0a67b95bc3..04e8859c39ac 100644
--- a/pkgs/development/python-modules/watermark/default.nix
+++ b/pkgs/development/python-modules/watermark/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "watermark";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "rasbt";
     repo = "watermark";
     tag = "v${version}";
-    hash = "sha256-UR4kV6UoZ/JLO19on+qEH+M05QIsT0SXvXJtTMCKuZM=";
+    hash = "sha256-vHnXPGHPQz6+y2ZvfmUouL/3JlATGo4fmZ8AIk+bNEU=";
   };
 
   nativeBuildInputs = [ setuptools ];
