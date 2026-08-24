From: =?utf-8?q?Anger_J=C3=A9r=C3=A9my?= <angerj.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpv: 0.9.0 -> 0.9.1
Date: Mon, 24 Aug 2026 10:15:00 +0000
Message-ID: <556029.patch.ae7cca0f28d7@nixpkgs.nixlore.dev>
In-Reply-To: <556029@nixpkgs.nixlore.dev>
References: <556029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556029/commits/ae7cca0f28d79074b5d7f134b78e0f265e48513f
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpv/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vp/vpv/package.nix b/pkgs/by-name/vp/vpv/package.nix
index 583c87ab741d..17e9c0172cde 100644
--- a/pkgs/by-name/vp/vpv/package.nix
+++ b/pkgs/by-name/vp/vpv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   cmake,
   pkg-config,
   libGL,
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpv";
-  version = "0.9.0";
+  version = "0.9.1";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "kidanger";
     repo = "vpv";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eyfRMoocKEt0VezDRm5Tq7CjpEyfrcEb6WcUSO5M1Og=";
+    sha256 = "sha256-S7+o2tPo5jvSHqm4S3wIzF2eRNZmMEZJcYV2tNLNPko=";
   };
 
   cargoRoot = "src/fuzzy-finder";
