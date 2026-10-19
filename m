From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meep: 1.34.0 -> 1.35.0
Date: Mon, 19 Oct 2026 05:42:19 +0000
Message-ID: <575850.patch.29f8b842dea4@nixpkgs.nixlore.dev>
In-Reply-To: <575850@nixpkgs.nixlore.dev>
References: <575850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575850/commits/29f8b842dea47fafd812b9e36a1e60a7cb29fb95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index aaf6f1d6f917..fb1ca9f490ed 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -36,13 +36,13 @@ assert !lapack.isILP64;
 
 buildPythonPackage rec {
   pname = "meep";
-  version = "1.34.0";
+  version = "1.35.0";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = "meep";
     tag = "v${version}";
-    hash = "sha256-k6RccmCO2of3ENW0ZEqmi5BoqE0SPgYId6VFYAAjOFA=";
+    hash = "sha256-ijgzu4gWH0n3G9P0T9JhYbnyLLf5NCbYgExJIyBTWfk=";
   };
 
   pyproject = false;
