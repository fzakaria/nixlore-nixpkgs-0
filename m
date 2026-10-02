From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.textual-fastdatatable: 0.19.2 -> 0.19.3
Date: Fri, 02 Oct 2026 11:03:47 +0000
Message-ID: <569399.patch.9dc8dbcf045f@nixpkgs.nixlore.dev>
In-Reply-To: <569399@nixpkgs.nixlore.dev>
References: <569399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569399/commits/9dc8dbcf045f375404e8402aed90a7e5f1852ec6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/textual-fastdatatable/compare/v0.19.2...v0.19.3

Changelog: https://github.com/tconbeer/textual-fastdatatable/releases/tag/v0.19.3
---
 .../python-modules/textual-fastdatatable/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-fastdatatable/default.nix b/pkgs/development/python-modules/textual-fastdatatable/default.nix
index 9a6d11953bde..5526251e06e6 100644
--- a/pkgs/development/python-modules/textual-fastdatatable/default.nix
+++ b/pkgs/development/python-modules/textual-fastdatatable/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-fastdatatable";
-  version = "0.19.2";
+  version = "0.19.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tconbeer";
     repo = "textual-fastdatatable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-buOgvDFzK6wRrzm7AvT7BFFzHbCNEqX3OVsFS1FyJio=";
+    hash = "sha256-7joocouG80vyGvGMOw09vgvzex0+38PBZA+6kDrORIY=";
   };
 
   build-system = [ hatchling ];
