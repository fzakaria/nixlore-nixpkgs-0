From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.bumble: 0.0.236 -> 0.0.237
Date: Thu, 03 Dec 2026 01:24:47 +0000
Message-ID: <596878.patch.eee379c5acf1@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/eee379c5acf19fa116f72d8d95428a48f944b8bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/bumble/compare/v0.0.236...v0.0.237

Changelog: https://github.com/google/bumble/releases/tag/v0.0.237
---
 pkgs/development/python-modules/bumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bumble/default.nix b/pkgs/development/python-modules/bumble/default.nix
index 26653992d848..2da84c16110a 100644
--- a/pkgs/development/python-modules/bumble/default.nix
+++ b/pkgs/development/python-modules/bumble/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bumble";
-  version = "0.0.236";
+  version = "0.0.237";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "bumble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CHCzR22gxiWSePOlxwmuCo38t9FwYnz9h7MghnIHvsM=";
+    hash = "sha256-H4uDx68crOQ9mdlpKKib9LytTm2+GQe1TLPGv12fby0=";
   };
 
   build-system = [
