From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysatochip: 0.18.7 -> 0.18.10
Date: Fri, 16 Oct 2026 11:02:48 +0000
Message-ID: <574800.patch.2d4dcc32eb36@nixpkgs.nixlore.dev>
In-Reply-To: <574800@nixpkgs.nixlore.dev>
References: <574800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574800/commits/2d4dcc32eb36169dbca643b707e66436f5323b9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysatochip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
index 091128a82c77..7d0519868602 100644
--- a/pkgs/development/python-modules/pysatochip/default.nix
+++ b/pkgs/development/python-modules/pysatochip/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pysatochip";
-  version = "0.18.7";
+  version = "0.18.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Toporin";
     repo = "pysatochip";
     tag = "v${version}";
-    hash = "sha256-J4VGdeC+IowqWnCP8JFWGU8yPEaYCzfVn6F025/mwKY=";
+    hash = "sha256-7hEcCLd5o/ZRAtCKvplJ30ER7NRffQtB3QAGvfj091w=";
   };
 
   postPatch = ''
