From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plac: 1.4.3 -> 1.4.5
Date: Sun, 24 Aug 2025 09:16:26 +0000
Message-ID: <436412.patch.5524d0c2f5a8@nixpkgs.nixlore.dev>
In-Reply-To: <436412@nixpkgs.nixlore.dev>
References: <436412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436412/commits/5524d0c2f5a8bab2437018e36da163303d1ad20f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plac/default.nix b/pkgs/development/python-modules/plac/default.nix
index fe8f973132f0..d263ee27fce5 100644
--- a/pkgs/development/python-modules/plac/default.nix
+++ b/pkgs/development/python-modules/plac/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "plac";
-  version = "1.4.3";
+  version = "1.4.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "ialbert";
     repo = "plac";
     tag = "v${version}";
-    hash = "sha256-EWwDtS2cRLBe4aZuH72hgg2BQnVJQ39GmPx05NxTNjE=";
+    hash = "sha256-GcPZ9Ufr2NU+95XZRVgB0+cKGAc17kIYxuxYvWiq//4=";
   };
 
   # tests are broken, see https://github.com/ialbert/plac/issues/74
