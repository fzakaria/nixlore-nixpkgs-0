From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxbox: 3.8.1 -> 3.9.1
Date: Sun, 29 Nov 2026 02:37:29 +0000
Message-ID: <594849.patch.3e2f48ca1b6f@nixpkgs.nixlore.dev>
In-Reply-To: <594849@nixpkgs.nixlore.dev>
References: <594849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594849/commits/3e2f48ca1b6fd0307fb5094521a7ca8a884b82d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
index fb5a8fc1f161..906cc898ba0b 100644
--- a/pkgs/by-name/tu/tuxbox/package.nix
+++ b/pkgs/by-name/tu/tuxbox/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tuxbox";
-  version = "3.8.1";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AndyCappDev";
     repo = "tuxbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xf2wBXWhYW9xOULeYE9g1NpGSeKT4S1txc36p3gOLD0=";
+    hash = "sha256-6qocxopN7TJhYVRXH4JPwbf3LJQuoPVz8Y+w0dIHYUM=";
   };
 
   build-system = [ python3Packages.setuptools ];
