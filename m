From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sigima: 1.1.5 -> 1.1.6
Date: Tue, 04 Aug 2026 10:08:45 +0000
Message-ID: <549085.patch.5a3290600827@nixpkgs.nixlore.dev>
In-Reply-To: <549085@nixpkgs.nixlore.dev>
References: <549085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549085/commits/5a329060082745aa7587c38fbbbb1ce952f25b01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
index 4ba1f3fe14f5..3a67da084def 100644
--- a/pkgs/development/python-modules/sigima/default.nix
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -47,7 +47,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigima";
-  version = "1.1.5";
+  version = "1.1.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DataLab-Platform";
     repo = "Sigima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WRuTncx6iKQVdKjDaSwg/hVcBM4WxLGq1pcMEMXMVQI=";
+    hash = "sha256-Z4U+l2SUqGvKV8+I1/j+OfymmyFKTiBy5Rr6iiz31xY=";
   };
 
   build-system = [
