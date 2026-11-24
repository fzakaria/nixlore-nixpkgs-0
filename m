From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.boto3-stubs: 1.44.9 -> 1.44.10
Date: Tue, 24 Nov 2026 09:23:49 +0000
Message-ID: <592499.patch.f3a6ee51bdb4@nixpkgs.nixlore.dev>
In-Reply-To: <592499@nixpkgs.nixlore.dev>
References: <592499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592499/commits/f3a6ee51bdb489de5d886638585a976597723e6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index e3516c654832..92f215122590 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.9";
+  version = "1.44.10";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-huqeRjvFsfuiuUOIgdPhoPqLAiPA53VABIVp3jOwHoA=";
+    hash = "sha256-lJX9GL9vjPBbA5AqDl1KM3XAx/TbtrHRObiaoaIPGaY=";
   };
 
   build-system = [ setuptools ];
