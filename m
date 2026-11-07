From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylibftdi: 0.24.0 -> 0.25.0
Date: Sat, 07 Nov 2026 09:47:26 +0000
Message-ID: <584358.patch.54a9eeb4819b@nixpkgs.nixlore.dev>
In-Reply-To: <584358@nixpkgs.nixlore.dev>
References: <584358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584358/commits/54a9eeb4819bed290618ebd4903cc79cac7151bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibftdi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
index e2ad0e93337a..88e197cefd91 100644
--- a/pkgs/development/python-modules/pylibftdi/default.nix
+++ b/pkgs/development/python-modules/pylibftdi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pylibftdi";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4iKbwQ0HfwGMvnsrSQInsrU4ZD+m97/xMs3hVUnKEps=";
+    hash = "sha256-ARNh/dnv3FLY0/7aOnkXaD8TaOf7XFmtVQ79ZRmwP5k=";
   };
 
   build-system = [ setuptools ];
