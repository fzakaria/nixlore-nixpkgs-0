From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eyed3: 0.9.9 -> 0.9.10
Date: Sat, 05 Dec 2026 00:48:46 +0000
Message-ID: <597740.patch.11b7a93ad180@nixpkgs.nixlore.dev>
In-Reply-To: <597740@nixpkgs.nixlore.dev>
References: <597740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597740/commits/11b7a93ad180fc7fc170169eafeeb7424c8163c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eyed3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eyed3/default.nix b/pkgs/development/python-modules/eyed3/default.nix
index 56fdbb9cc594..9284658ab143 100644
--- a/pkgs/development/python-modules/eyed3/default.nix
+++ b/pkgs/development/python-modules/eyed3/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.9.9";
+  version = "0.9.10";
   pname = "eyed3";
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "nicfit";
     repo = "eyeD3";
     tag = "v${version}";
-    hash = "sha256-Brtxi0B52kvSU12va5X+KNtNV9cyK2TUefyZYZI87JQ=";
+    hash = "sha256-tVTiBex7Vgu+ORYOSRks2BuURq/sBchnTQOaA10m1eg=";
   };
 
   build-system = [ setuptools ];
