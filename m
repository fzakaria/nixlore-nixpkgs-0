From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boschshcpy: 0.6.15 -> 0.6.19
Date: Tue, 13 Oct 2026 09:01:59 +0000
Message-ID: <573536.patch.2ac2a739320b@nixpkgs.nixlore.dev>
In-Reply-To: <573536@nixpkgs.nixlore.dev>
References: <573536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573536/commits/2ac2a739320b94c7d6f4aa1ab3435f8873e6258c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boschshcpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boschshcpy/default.nix b/pkgs/development/python-modules/boschshcpy/default.nix
index 96a2506a9e52..bfda85ea3fe4 100644
--- a/pkgs/development/python-modules/boschshcpy/default.nix
+++ b/pkgs/development/python-modules/boschshcpy/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boschshcpy";
-  version = "0.6.15";
+  version = "0.6.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tschamm";
     repo = "boschshcpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qZPscRRZl+Grnp0ss1suQ892Fmv0+AYMAzSmhY5eaIc=";
+    hash = "sha256-skXWyHbrq0raVmmHR+M90J0HcRNOtyFOFErRdn53QKg=";
   };
 
   build-system = [ setuptools ];
