From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: 0.5.0 -> 0.5.2
Date: Tue, 10 Nov 2026 17:08:13 +0000
Message-ID: <586259.patch.93f66d9fa3bf@nixpkgs.nixlore.dev>
In-Reply-To: <586259@nixpkgs.nixlore.dev>
References: <586259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586259/commits/93f66d9fa3bfcf43f6cc3f732ed52f64e82a5af2
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://codeberg.org/river/river/releases/tag/v0.5.1
https://codeberg.org/river/river/releases/tag/v0.5.2

Diff: https://codeberg.org/river/river/compare/v0.5.0...v0.5.2
---
 pkgs/by-name/ri/river/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index d65fdf84735a..94c2ae6ec379 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -18,16 +18,16 @@
   wayland-scanner,
   wlroots_0_20,
   xwayland,
-  zig_0_16,
+  zig_0_17,
   withManpages ? true,
   xwaylandSupport ? true,
 }:
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river";
-  version = "0.5.0";
+  version = "0.5.2";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "river";
     repo = "river";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yn0+V0PMT+PIV4dVuy4d3BAEfLj5hwLh5ngGpM3RbHY=";
+    hash = "sha256-60ezbC1xntng5tOUzk20J881mGljc9UZIE5EuzwY9mY=";
   };
 
   strictDeps = true;
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-u7lnnqxrTdaiqNOeFrqvesDM6B4YUjYkmP7CtGOBDIs=";
+    hash = "sha256-m9qXQPqrZzw7N0VjfCFJ3PZKbb3udzR0r8Xys4YEGL4=";
   };
 
   postConfigure = ''
