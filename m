From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: 26.09 -> 26.11
Date: Sun, 29 Nov 2026 21:01:42 +0000
Message-ID: <595223.patch.7f125cc27ac3@nixpkgs.nixlore.dev>
In-Reply-To: <595223@nixpkgs.nixlore.dev>
References: <595223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595223/commits/7f125cc27ac335e98383b0f3313ab329bc3806a6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openloco/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 10064f70e9c7..19846f6c3bee 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openloco";
-  version = "26.09";
+  version = "26.11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenLoco";
     repo = "OpenLoco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qAppsd/aznLs2HMfbGg+mKx6RwFeJCrYL7qxXc+UdWc=";
+    hash = "sha256-kMOpyiinfvaxpBPmkuPlbtfyrMiXvV1AKgVvVYxc8hE=";
   };
 
   postPatch = ''
@@ -115,13 +115,13 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckKeepEnvironment = lib.optionals stdenv.hostPlatform.isDarwin [ "CFFIXED_USER_HOME" ];
 
   passthru = {
-    commit = "ec72a7d";
-    objects-version = "0.1.12";
+    commit = "972a18d";
+    objects-version = "0.1.13";
     sfl-version = "2.2.0";
 
     objects = fetchurl {
       url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v${finalAttrs.passthru.objects-version}/objects.zip";
-      hash = "sha256-nmWWqqUrIpbPx3m746qwHQ+zfvYfyyPNDl/00rnoRso=";
+      hash = "sha256-WvPb9mDtDiC59CWkb7vWGKUqSP6W+jpN/qH98TiVCwo=";
     };
     sfl = fetchFromGitHub {
       owner = "slavenf";
