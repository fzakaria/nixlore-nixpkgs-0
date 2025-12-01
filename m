From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 7.23.0 -> 7.33.0
Date: Mon, 01 Dec 2025 03:55:16 +0000
Message-ID: <466726.patch.e79e101b66c4@nixpkgs.nixlore.dev>
In-Reply-To: <466726@nixpkgs.nixlore.dev>
References: <466726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466726/commits/e79e101b66c4c1fe8357d8d7cefb91e15cdc15ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 54a9c6d68609..4931b87306fa 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "7.23.0";
+  version = "7.33.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${version}";
-    hash = "sha256-UScv0RAIgkFYl3yJZDuSzXXV3iI/3maV42hN4EtfUio=";
+    hash = "sha256-mLocLKxslvaGcWrUAgZZ3LUeACErCd16c4QiNaNFBWU=";
   };
 
   build-system = [ poetry-core ];
