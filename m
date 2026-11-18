From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pwntools: 4.15.0 -> 4.15.1
Date: Wed, 18 Nov 2026 01:12:55 +0000
Message-ID: <589710.patch.6c4cc22b09b7@nixpkgs.nixlore.dev>
In-Reply-To: <589710@nixpkgs.nixlore.dev>
References: <589710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589710/commits/6c4cc22b09b7ee3a0cc737bf8dee8c314aaab628
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwntools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 5f7d03a377de..c96de1e3b143 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -33,12 +33,12 @@ let
 in
 buildPythonPackage rec {
   pname = "pwntools";
-  version = "4.15.0";
+  version = "4.15.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2ZqRcpjBynJBtRu6mtIhLyr0Qe9mSIBZskJlCOmip3Y=";
+    hash = "sha256-fWGq2QV81Vdx2jBuO6P4DU1B7y6n/6LvFci/+s7Sc6I=";
   };
 
   postPatch = ''
