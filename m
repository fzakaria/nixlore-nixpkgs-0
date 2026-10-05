From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] picard: add versionCheckHook
Date: Mon, 05 Oct 2026 12:58:20 +0000
Message-ID: <570508.patch.a84b9a7608ee@nixpkgs.nixlore.dev>
In-Reply-To: <570508@nixpkgs.nixlore.dev>
References: <570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570508/commits/a84b9a7608eede9f1f1a6068412804c3a599ebe3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index cf600e474beb..531b30c2cea4 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -12,6 +12,7 @@
   gst_all_1,
 
   writableTmpDirAsHomeHook,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -92,6 +93,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     pythonPackages.pytestCheckHook
     writableTmpDirAsHomeHook
+    versionCheckHook
   ];
   doCheck = true;
 
