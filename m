From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendataloader-pdf: 2.5.20 -> 2.5.22
Date: Sat, 14 Nov 2026 07:06:59 +0000
Message-ID: <587993.patch.f8486c9f9272@nixpkgs.nixlore.dev>
In-Reply-To: <587993@nixpkgs.nixlore.dev>
References: <587993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587993/commits/f8486c9f9272fc31d7adbfb18aaebe6ab6fb04eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendataloader-pdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opendataloader-pdf/package.nix b/pkgs/by-name/op/opendataloader-pdf/package.nix
index 9925888dc508..a9402b0f1d2e 100644
--- a/pkgs/by-name/op/opendataloader-pdf/package.nix
+++ b/pkgs/by-name/op/opendataloader-pdf/package.nix
@@ -8,7 +8,7 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "opendataloader-pdf";
-  version = "2.5.20";
+  version = "2.5.22";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ maven.buildMavenPackage (finalAttrs: {
     owner = "opendataloader-project";
     repo = "opendataloader-pdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LMeQY+/heCP7s7u6piiWmg/K3XuytVED1Yro00PUQ/o=";
+    hash = "sha256-ew40Va4TKSVaKS77eneW4sX+jI3l7UUOSt0ala5bxkQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/java";
