From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cheetah3: 3.4.0 -> 3.4.0.post5
Date: Sun, 30 Nov 2025 01:30:15 +0000
Message-ID: <466442.patch.31d56969a4c6@nixpkgs.nixlore.dev>
In-Reply-To: <466442@nixpkgs.nixlore.dev>
References: <466442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466442/commits/31d56969a4c6ed89d04b9e5e4408c6b5c776f7e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cheetah3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
index b448def48013..2e5a5bf16390 100644
--- a/pkgs/development/python-modules/cheetah3/default.nix
+++ b/pkgs/development/python-modules/cheetah3/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "cheetah3";
-  version = "3.4.0";
+  version = "3.4.0.post5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "CheetahTemplate3";
     repo = "cheetah3";
     tag = version;
-    hash = "sha256-yIdswcCuoDR3R/Subl22fKB55pgw/sDkrPy+vwNgaxI=";
+    hash = "sha256-qWV6ncSe4JbGZD7sLc/kEXY1pUM1II24UgsS/zX872Y=";
   };
 
   doCheck = false; # Circular dependency
