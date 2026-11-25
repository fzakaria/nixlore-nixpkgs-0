From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-mosaic: 0.7.0 -> 0.8.2
Date: Wed, 25 Nov 2026 09:58:56 +0000
Message-ID: <592964.patch.b572d38b36a4@nixpkgs.nixlore.dev>
In-Reply-To: <592964@nixpkgs.nixlore.dev>
References: <592964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592964/commits/b572d38b36a4f1e067fac8a5a3da8eda030f2b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-mosaic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/swh-mosaic/default.nix b/pkgs/development/python-modules/swh-mosaic/default.nix
index 3955a54d2e27..fb309bbabc9b 100644
--- a/pkgs/development/python-modules/swh-mosaic/default.nix
+++ b/pkgs/development/python-modules/swh-mosaic/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-mosaic";
-  version = "0.7.0";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -27,12 +27,12 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-mosaic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1zHImrEnSIChC0eL+e89xbAnOTbaKLf18aTaXWfu9BI=";
+    hash = "sha256-t4awnyUSwsmPR7o22oaFmV1RF8AaxqiZWc1p1PEqmdM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-7klHrx6N2h9egiLdSVki6i5GBPn7wMXrw3YbndreHbQ=";
+    hash = "sha256-ZdTSPOsq2V7B2jMVjqaSKxWt98HhCuVgKakjdImdtn4=";
   };
 
   build-system = [
