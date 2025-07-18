From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dict2xml: 1.7.6 -> 1.7.7
Date: Fri, 18 Jul 2025 11:07:16 +0000
Message-ID: <426343.patch.84af8d310567@nixpkgs.nixlore.dev>
In-Reply-To: <426343@nixpkgs.nixlore.dev>
References: <426343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426343/commits/84af8d310567f68214c65a9b3372ce0a32a84f07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dict2xml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dict2xml/default.nix b/pkgs/development/python-modules/dict2xml/default.nix
index c5a7ccd23b52..07d12711e23c 100644
--- a/pkgs/development/python-modules/dict2xml/default.nix
+++ b/pkgs/development/python-modules/dict2xml/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "dict2xml";
-  version = "1.7.6";
+  version = "1.7.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "delfick";
     repo = "python-dict2xml";
     tag = "release-${version}";
-    hash = "sha256-5GnIVpG2xHKYv27sSjjmm8JsZ1YR9Mvc3SqE4SnE84o=";
+    hash = "sha256-66ODdslXF6nWYqJku8cNG0RPK/YGEfbpHwVLLnSoDrk=";
   };
 
   nativeBuildInputs = [ hatchling ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to convert a Python dictionary into an XML string";
     homepage = "https://github.com/delfick/python-dict2xml";
-    changelog = "https://github.com/delfick/python-dict2xml/releases/tag/release-${version}";
+    changelog = "https://github.com/delfick/python-dict2xml/releases/tag/release-${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ johnazoidberg ];
   };
