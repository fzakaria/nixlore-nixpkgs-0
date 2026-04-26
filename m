From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.secure: 1.0.1 -> 2.0.1
Date: Sun, 26 Apr 2026 06:37:12 +0000
Message-ID: <513601.patch.371b06a0a820@nixpkgs.nixlore.dev>
In-Reply-To: <513601@nixpkgs.nixlore.dev>
References: <513601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513601/commits/371b06a0a820fbe19bc6452570cb21be1d680d05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/secure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/secure/default.nix b/pkgs/development/python-modules/secure/default.nix
index 132d5e1fb6b2..c111b27f9193 100644
--- a/pkgs/development/python-modules/secure/default.nix
+++ b/pkgs/development/python-modules/secure/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "secure";
-  version = "1.0.1";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "typeerror";
     repo = "secure.py";
     tag = "v${version}";
-    hash = "sha256-lyosOejztFEINGKO0wAYv3PWBL7vpmAq+eQunwP9h5I=";
+    hash = "sha256-ZUipbCDyKd3hxLh6nE0f7DrPVLfUoRFCKPrw5KcqVHM=";
   };
 
   build-system = [ setuptools ];
