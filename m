From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-geo: 0.5.2 -> 0.5.3
Date: Fri, 24 Jul 2026 04:31:02 +0000
Message-ID: <545116.patch.c349f19d7238@nixpkgs.nixlore.dev>
In-Reply-To: <545116@nixpkgs.nixlore.dev>
References: <545116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545116/commits/c349f19d7238c5ba21725cc24ad7b6addbdc42b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odc-geo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odc-geo/default.nix b/pkgs/development/python-modules/odc-geo/default.nix
index 3f4f03848bd2..b3943537e64c 100644
--- a/pkgs/development/python-modules/odc-geo/default.nix
+++ b/pkgs/development/python-modules/odc-geo/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "odc-geo";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     owner = "opendatacube";
     repo = "odc-geo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iubxn3ysx7aIMSrlrPPnfKYI8K7wSugM0/Zp2YIXeIg=";
+    hash = "sha256-twQSp2QeOKpx+JB+GoYjwowlbJCZLFN1UkscjO24xQ4=";
   };
 
   build-system = [
