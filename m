From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_079/100]_xpdf:_4.05_=E2=86=92_4.06?=
Date: Mon, 01 Dec 2025 13:44:08 +0000
Message-ID: <466816.patch.dbd3959d99bb@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/dbd3959d99bb1ec4f957f4f08d353e95ab991252
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc2f38e342f43307f8eaa6b5aad4ff60e185b4f2)
---
 pkgs/applications/misc/xpdf/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index b089e0c39426..c8b01ecb2754 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -22,14 +22,14 @@ assert enablePrinting -> cups != null;
 
 stdenv.mkDerivation rec {
   pname = "xpdf";
-  version = "4.05";
+  version = "4.06";
 
   src = fetchzip {
     urls = [
       "https://dl.xpdfreader.com/xpdf-${version}.tar.gz"
       "https://dl.xpdfreader.com/old/xpdf-${version}.tar.gz"
     ];
-    hash = "sha256-LBxKSrXTdoulZDjPiyYMaJr63jFHHI+VCgVJx310i/w=";
+    hash = "sha256-n8Qeb1OKELzkjK+wqWlKbjt2XVX/+6hfbbFvw3EzS1w=";
   };
 
   # Fix "No known features for CXX compiler", see
@@ -95,13 +95,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ sikmir ];
     knownVulnerabilities = [
       "CVE-2023-26930"
-      "CVE-2024-2971"
-      "CVE-2024-3247"
-      "CVE-2024-3248"
-      "CVE-2024-3900"
-      "CVE-2024-4141"
-      "CVE-2024-4568"
-      "CVE-2024-4976"
     ];
   };
 }
