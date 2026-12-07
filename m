From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: 26.11 -> 26.12
Date: Mon, 07 Dec 2026 01:32:30 +0000
Message-ID: <598543.patch.bbf2a01c84e7@nixpkgs.nixlore.dev>
In-Reply-To: <598543@nixpkgs.nixlore.dev>
References: <598543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598543/commits/bbf2a01c84e70efe8dd40ab12d16158b12bf4ed0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenLoco/OpenLoco/releases/tag/v26.12
https://github.com/OpenLoco/OpenLoco/compare/v26.11...v26.12
---
 pkgs/by-name/op/openloco/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 19846f6c3bee..0717da39e538 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openloco";
-  version = "26.11";
+  version = "26.12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenLoco";
     repo = "OpenLoco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kMOpyiinfvaxpBPmkuPlbtfyrMiXvV1AKgVvVYxc8hE=";
+    hash = "sha256-efC2r79NFAwSnw7IRB2KsPBY99Yc07vs5mP5LIddsfY=";
   };
 
   postPatch = ''
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckKeepEnvironment = lib.optionals stdenv.hostPlatform.isDarwin [ "CFFIXED_USER_HOME" ];
 
   passthru = {
-    commit = "972a18d";
+    commit = "9850301";
     objects-version = "0.1.13";
     sfl-version = "2.2.0";
 
