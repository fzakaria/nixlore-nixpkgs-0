From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu: 2.12.0 -> 2.13.0
Date: Thu, 26 Nov 2026 13:44:36 +0000
Message-ID: <593641.patch.96101a13d57e@nixpkgs.nixlore.dev>
In-Reply-To: <593641@nixpkgs.nixlore.dev>
References: <593641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593641/commits/96101a13d57e138fdf29b8e8b914230327a79b98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca2f7a514c89f515c7b98d60c3b6dcc23e0fc72f)
---
 pkgs/by-name/nc/ncdu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index 7adc3e360ab7..386d1aeef902 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -18,13 +18,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "BratishkaErik";
     repo = "ncdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GjwOL95wjerAcuURzX2McmP5djsRktpzPuH7v7TCFNU=";
+    hash = "sha256-3eHnnOOf9yKHaQUe8Iv5mk0KR+v3DSs22La7z0xuSt8=";
   };
 
   __structuredAttrs = true;
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetchAll = true;
-    hash = "sha256-xWySGABNzbzr63JsEZOsTWqE/ozEMLRXKOIYCzYmmYs=";
+    hash = "sha256-6iU/V5hLzox9Ot8Viiij0TeX6t9m4dtXTQvBPAx1Uyg=";
   };
 
   postConfigure = ''
