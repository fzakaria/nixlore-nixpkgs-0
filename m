From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devede: 4.21.3.1 -> 4.22.1
Date: Tue, 18 Aug 2026 07:17:48 +0000
Message-ID: <553824.patch.33369fd6701d@nixpkgs.nixlore.dev>
In-Reply-To: <553824@nixpkgs.nixlore.dev>
References: <553824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553824/commits/33369fd6701d0e1de5db238f5da483730abe9dd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devede/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devede/package.nix b/pkgs/by-name/de/devede/package.nix
index ffe4a94a5254..1ddefd4c3a63 100644
--- a/pkgs/by-name/de/devede/package.nix
+++ b/pkgs/by-name/de/devede/package.nix
@@ -33,7 +33,7 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "devede";
-  version = "4.21.3.1";
+  version = "4.22.1";
   pyproject = true;
   namePrefix = "";
 
@@ -41,7 +41,7 @@ buildPythonApplication (finalAttrs: {
     owner = "rastersoft";
     repo = "devedeng";
     tag = finalAttrs.version;
-    hash = "sha256-81H063PpBF/+JDsRgBLwfAevb11yNkDtH4KdtOAL/Fg=";
+    hash = "sha256-r3ReIdNIJss1FvbKT2WekzVugxelnTvgfpmZ1X0D5ss=";
   };
 
   nativeBuildInputs = [
