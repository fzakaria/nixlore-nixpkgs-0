From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rad-key: 0.2.1 -> 0.2.2
Date: Tue, 06 Oct 2026 20:25:36 +0000
Message-ID: <571032.patch.85003f05420d@nixpkgs.nixlore.dev>
In-Reply-To: <571032@nixpkgs.nixlore.dev>
References: <571032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571032/commits/85003f05420dc07843c44f11d2c9a297fff44b12
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.defelo.de/nodes/radicle.defelo.de/rad:zFF3JpT1VrrsDYogDPtVZMHw6P4x/tree/CHANGELOG.md
---
 pkgs/by-name/ra/rad-key/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rad-key/package.nix b/pkgs/by-name/ra/rad-key/package.nix
index 1fe9511a1f11..66e595291516 100644
--- a/pkgs/by-name/ra/rad-key/package.nix
+++ b/pkgs/by-name/ra/rad-key/package.nix
@@ -2,17 +2,17 @@
   lib,
   stdenvNoCC,
   fetchFromRadicle,
-  zig_0_16,
+  zig_0_17,
   versionCheckHook,
 }:
 
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rad-key";
-  version = "0.2.1";
+  version = "0.2.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     seed = "radicle.defelo.de";
     repo = "zFF3JpT1VrrsDYogDPtVZMHw6P4x";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-zQMfxEAWDP+4kNObtrf7dJCLrLeJB48Lv6g+bTF8d68=";
+    hash = "sha256-tHMq0nToYLg9YbcF8p5MTTTNaJK3GWuuA+bTd3qJHoU=";
   };
 
   nativeBuildInputs = [ zig ];
