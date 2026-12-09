From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sigima: 1.4.1 -> 1.4.2
Date: Wed, 09 Dec 2026 08:25:12 +0000
Message-ID: <599737.patch.82ae52aeb95b@nixpkgs.nixlore.dev>
In-Reply-To: <599737@nixpkgs.nixlore.dev>
References: <599737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599737/commits/82ae52aeb95ba5e335b88f7410799b015eab2e40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
index 5d83c504c2c2..b376c70c9370 100644
--- a/pkgs/development/python-modules/sigima/default.nix
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -46,7 +46,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigima";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DataLab-Platform";
     repo = "Sigima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hrkGBSWtKuLXVHi0RXyUWf66XkhLPgdOHaUTrNtBrVU=";
+    hash = "sha256-NuU704oGCZY8smXA2mzlsFg1VaWdyZrGaxGnFy1t1SM=";
   };
 
   build-system = [
