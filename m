From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannote-database: 5.0.1 -> 5.1.3
Date: Mon, 25 Aug 2025 10:33:23 +0000
Message-ID: <436741.patch.5ba270eebfd5@nixpkgs.nixlore.dev>
In-Reply-To: <436741@nixpkgs.nixlore.dev>
References: <436741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436741/commits/5ba270eebfd5dcb1857fa9509cf7e825acb04ed8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannote-database/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-database/default.nix b/pkgs/development/python-modules/pyannote-database/default.nix
index ddd3ec0ac1d1..2ade047d9b39 100644
--- a/pkgs/development/python-modules/pyannote-database/default.nix
+++ b/pkgs/development/python-modules/pyannote-database/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pyannote-database";
-  version = "5.0.1";
+  version = "5.1.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "pyannote";
     repo = "pyannote-database";
     tag = version;
-    hash = "sha256-A7Xr24O8OvVAlURrR+SDCh8Uv9Yz3AUJSFDyDShVVjA=";
+    hash = "sha256-MQSSS3h4Jyxs3kwvSYNjBWbY6l/SIIUCTxXInLFE8F8=";
   };
 
   postPatch = ''
