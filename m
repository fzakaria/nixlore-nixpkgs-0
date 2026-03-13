From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nlpo3: 1.4.0-unstable-2024-11-11 -> 1.4.0
Date: Fri, 13 Mar 2026 06:39:41 +0000
Message-ID: <499483.patch.8c2d06b2ade2@nixpkgs.nixlore.dev>
In-Reply-To: <499483@nixpkgs.nixlore.dev>
References: <499483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499483/commits/8c2d06b2ade2315f81eca35566682ed59a3fd2e2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nlpo3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
index ceb9baf65e28..5a8f34c12c83 100644
--- a/pkgs/development/python-modules/nlpo3/default.nix
+++ b/pkgs/development/python-modules/nlpo3/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nlpo3";
-  version = "1.4.0-unstable-2024-11-11";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyThaiNLP";
     repo = "nlpo3";
-    rev = "280c47b7f98e88319c1a4ac2c7a2e5f273c00621";
-    hash = "sha256-bEN2SaINfqvTIPSROXApR3zoLdjZY0h6bdAzbMHrJdM=";
+    tag = "nlpo3-python-v${finalAttrs.version}";
+    hash = "sha256-GQwUKc6VXF1mDzvB2HBwHlaC0Eu3sZvlTuGe0CDrP4k=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src sourceRoot;
-    hash = "sha256-S5nDOz/3ZenvMs8ruybEu5ULefeYGPIKO8kCW3dTa+E=";
+    hash = "sha256-Kp2FL6GXb5g5jqvFWZxZUy7OuGaavN9DZkp9kdI4d/4=";
   };
 
   preCheck = ''
