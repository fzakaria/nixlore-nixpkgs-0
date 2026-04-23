From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiousbwatcher: 1.1.1 -> 1.1.2
Date: Thu, 23 Apr 2026 21:14:53 +0000
Message-ID: <512913.patch.1a1a59d28f59@nixpkgs.nixlore.dev>
In-Reply-To: <512913@nixpkgs.nixlore.dev>
References: <512913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512913/commits/1a1a59d28f59a7e0edb8ae98990ed4ab04dbcffa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiousbwatcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiousbwatcher/default.nix b/pkgs/development/python-modules/aiousbwatcher/default.nix
index 344ccde19b30..439b7bd0ef67 100644
--- a/pkgs/development/python-modules/aiousbwatcher/default.nix
+++ b/pkgs/development/python-modules/aiousbwatcher/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aiousbwatcher";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "aiousbwatcher";
     tag = "v${version}";
-    hash = "sha256-M9MUaB3oHELHdtgaWri9nILnVQpF2FJvHrL68jXeOqg=";
+    hash = "sha256-kCuY4+pdfnO8BuYSQjZEyGxSaCwVYXRHWYhnbzxlDzM=";
   };
 
   build-system = [ setuptools ];
