From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/53] python3Packages.pychromecast: 14.0.7 -> 14.0.9
Date: Thu, 04 Sep 2025 14:03:51 +0000
Message-ID: <440176.patch.79cd3ac2a4ba@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/79cd3ac2a4ba497715846e1896b4c0bc522396f2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/pychromecast/releases/tag/14.0.9
---
 pkgs/development/python-modules/pychromecast/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index 93ea352b2be7..e85eef588c46 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pychromecast";
-  version = "14.0.7";
+  version = "14.0.9";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -20,12 +20,12 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "pychromecast";
     tag = version;
-    hash = "sha256-NB/KXKgmyLAhsL/CD463eNMO8brye5LKVCkkD3EloPU=";
+    hash = "sha256-SpoVgXJV/9SVAcZXfeqpB3jkt9UUWcY9NBDGeIFhh4w=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-       --replace-fail "setuptools>=65.6,<78.0" setuptools \
+       --replace-fail "setuptools>=65.6,<81.0" setuptools \
        --replace-fail "wheel>=0.37.1,<0.46.0" wheel
   '';
 
