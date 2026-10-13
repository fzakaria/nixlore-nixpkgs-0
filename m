From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xandikos: 0.4.6 -> 0.4.9
Date: Tue, 13 Oct 2026 15:45:36 +0000
Message-ID: <573636.patch.d4b36e18de9f@nixpkgs.nixlore.dev>
In-Reply-To: <573636@nixpkgs.nixlore.dev>
References: <573636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573636/commits/d4b36e18de9fa6e41572cdde9d86999087736e70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jelmer/xandikos/compare/v0.4.6...v0.4.9

Changelog: https://github.com/jelmer/xandikos/blob/v0.4.9/NEWS
---
 pkgs/by-name/xa/xandikos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
index c0a514ff48eb..00d841b89593 100644
--- a/pkgs/by-name/xa/xandikos/package.nix
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xandikos";
-  version = "0.4.6";
+  version = "0.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "xandikos";
     tag = "v${version}";
-    hash = "sha256-MXCmk2SCOZRMCyrNCTdly323EoctjHMWOM96tfI0L7o=";
+    hash = "sha256-eZO0AFHJx+sdjWqQDvRNKxze74/y+x3Ox3xaNz7DbM8=";
   };
 
   build-system = with python3Packages; [
