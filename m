From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynndescent: 0.7.0 -> 0.8.0
Date: Sun, 06 Dec 2026 13:55:13 +0000
Message-ID: <598315.patch.28476299943b@nixpkgs.nixlore.dev>
In-Reply-To: <598315@nixpkgs.nixlore.dev>
References: <598315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598315/commits/28476299943bb637a3e33af5b0ce377efabae2ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynndescent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index fdc3b7b84adb..088fa44880c9 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynndescent";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "pynndescent";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-1mYBYnugMyHomNb4QAykClG6lDz9CxMSRceQ/GJwbek=";
+    hash = "sha256-jLK9VsuTI5AhLeS8RghGO3Fv0PnohMiGiJ36s5n+qmU=";
   };
 
   build-system = [ setuptools ];
