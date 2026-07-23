From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] odiff: 4.3.8 -> 4.5.0
Date: Thu, 23 Jul 2026 22:04:22 +0000
Message-ID: <545050.patch.ee85c6e05d61@nixpkgs.nixlore.dev>
In-Reply-To: <545050@nixpkgs.nixlore.dev>
References: <545050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545050/commits/ee85c6e05d6153abdc46e0dab080016ec3d55a6b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dmtrKovalenko/odiff/releases/tag/v4.5.0
Diff: https://github.com/dmtrKovalenko/odiff/compare/v4.3.8...v4.5.0
---
 pkgs/by-name/od/odiff/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/od/odiff/package.nix b/pkgs/by-name/od/odiff/package.nix
index 1b7bf4f3b793..96e67b409da8 100644
--- a/pkgs/by-name/od/odiff/package.nix
+++ b/pkgs/by-name/od/odiff/package.nix
@@ -3,18 +3,18 @@
   stdenv,
   installShellFiles,
   fetchFromGitHub,
-  zig_0_15,
+  zig_0_16,
   versionCheckHook,
   nasm,
   nix-update-script,
 }:
 
 let
-  zig = zig_0_15;
+  zig = zig_0_16;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odiff";
-  version = "4.3.8";
+  version = "4.5.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -22,13 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dmtrKovalenko";
     repo = "odiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YiyhhVV73XfVoYCRcYU7PL+Vrcwaf2FINH0W+Ejcu4Q=";
+    hash = "sha256-kUkt1N21ZuaXBuMFSrQbHgX2ItvSt8CIM3sT4d4bv5c=";
   };
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-gfZJhsd7p+CsYMN9Xepel4jxnDNhRwYRtkUAAf4TAnI=";
+    hash = "sha256-12dowp2dcZtvV7t2pZHgMMpywviAMZHFW1N6YG5uaXk=";
   };
 
   postConfigure = ''
