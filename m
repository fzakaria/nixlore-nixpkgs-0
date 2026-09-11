From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gliner: 0.2.28 -> 0.2.29
Date: Fri, 11 Sep 2026 19:25:28 +0000
Message-ID: <562373.patch.65b3173986ec@nixpkgs.nixlore.dev>
In-Reply-To: <562373@nixpkgs.nixlore.dev>
References: <562373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562373/commits/65b3173986eccfeb2aa2a9f5aa10e6a19e4da792
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gliner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gliner/default.nix b/pkgs/development/python-modules/gliner/default.nix
index 434ac1336b79..a6911bcb66ea 100644
--- a/pkgs/development/python-modules/gliner/default.nix
+++ b/pkgs/development/python-modules/gliner/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gliner";
-  version = "0.2.28";
+  version = "0.2.29";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "urchade";
     repo = "GLiNER";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x8qzi7v58RQvv6EcICOpG6mpT4xO0QrELzeKejNOAbw=";
+    hash = "sha256-Y/oj8iP9IOyWxDYX61fSVUReiOXL8jDxKrXF9n9700I=";
   };
 
   build-system = [
