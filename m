From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapillary_tools: 0.15.0 -> 0.15.1
Date: Fri, 20 Nov 2026 01:47:34 +0000
Message-ID: <590702.patch.4ea0af01691d@nixpkgs.nixlore.dev>
In-Reply-To: <590702@nixpkgs.nixlore.dev>
References: <590702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590702/commits/4ea0af01691da5bd6716d85fc5bb1b90453e40b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapillary_tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapillary_tools/package.nix b/pkgs/by-name/ma/mapillary_tools/package.nix
index f25d05173098..3c4bc5fd69da 100644
--- a/pkgs/by-name/ma/mapillary_tools/package.nix
+++ b/pkgs/by-name/ma/mapillary_tools/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mapillary-tools";
-  version = "0.15.0";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mapillary";
     repo = "mapillary_tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hrHenORxGgjOCuEl6IIRhWvAXXeHPkRNoFKdsmlxlIc=";
+    hash = "sha256-vjt8BQLS22wrcRfPedC5gqwz5V/e5GpnMEbjstGyGiY=";
   };
 
   build-system = with python3Packages; [
