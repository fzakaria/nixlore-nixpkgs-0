From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.10.8 -> 0.10.9
Date: Thu, 19 Nov 2026 06:26:00 +0000
Message-ID: <590238.patch.5fdca85cb70d@nixpkgs.nixlore.dev>
In-Reply-To: <590238@nixpkgs.nixlore.dev>
References: <590238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590238/commits/5fdca85cb70daddccf1c9ecbe7ec98490f1002eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.10.8...0.10.9

Changelog: https://github.com/trufae/parla/releases/tag/0.10.9
---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 05b2a79433d8..9bd7be0b30e6 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.10.8";
+  version = "0.10.9";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-PkGeisBPDiXsomRYQ6Qf3ECPy7JVON5nBMYamcgouBg=";
+    hash = "sha256-rrBkH+Uy/Nw6UZR0glM7RA38/A8EyWcP5seuuvPWmEw=";
   };
 
   nativeBuildInputs = [
