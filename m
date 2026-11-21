From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.pydyf: 0.12.1 -> 0.13.0
Date: Sat, 21 Nov 2026 22:08:39 +0000
Message-ID: <591501.patch.b76e5ddd5686@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/b76e5ddd56862ffcf6d5a559a060053b8d109b4e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CourtBouillon/pydyf/releases/tag/v0.13.0
---
 pkgs/development/python-modules/pydyf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
index 5f7fed5402e8..82d8e0ee5eec 100644
--- a/pkgs/development/python-modules/pydyf/default.nix
+++ b/pkgs/development/python-modules/pydyf/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "pydyf";
-  version = "0.12.1";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+9fnWVQaxyXCnFBmEgA945Mkm5QxDqeK5Eyx0EsiAJU=";
+    hash = "sha256-PBvVNscWHZ9HK4KoqqJ9M1mpBY7BLeFTAtkrNpDa5/U=";
   };
 
   postPatch = ''
