From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fwupd: 2.1.2 -> 2.1.3
Date: Sat, 25 Apr 2026 13:13:05 +0000
Message-ID: <513368.patch.1d37a606a967@nixpkgs.nixlore.dev>
In-Reply-To: <513368@nixpkgs.nixlore.dev>
References: <513368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513368/commits/1d37a606a967cf6c09d5bb89277baea0c869f13a
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwupd/fwupd/compare/2.1.2...2.1.3

Changelog: https://github.com/fwupd/fwupd/releases/tag/2.1.3
---
 pkgs/by-name/fw/fwupd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 8612011cc8cc..98e2082c0b38 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -127,7 +127,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "2.1.2";
+  version = "2.1.3";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fwupd";
     repo = "fwupd";
     tag = finalAttrs.version;
-    hash = "sha256-lNbm1E2Lqo8gXMNl6NodFNWhSizSxVIG1p5PI8Wj1Xw=";
+    hash = "sha256-AZ8DwhAoRLROExrGqEzzXppUI2285JoRZ4o748pyAaA=";
   };
 
   patches = [
