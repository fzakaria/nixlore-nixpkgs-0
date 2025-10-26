From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qpdf: 11.10.1 -> 12.2.0
Date: Sun, 26 Oct 2025 06:10:54 +0000
Message-ID: <455724.patch.5021ffab07a7@nixpkgs.nixlore.dev>
In-Reply-To: <455724@nixpkgs.nixlore.dev>
References: <455724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455724/commits/5021ffab07a7d9491f2c366cfc65efe097dd3347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qpdf/qpdf/compare/v11.10.1...v12.2.0

Changelog: https://qpdf.readthedocs.io/en/12.2/release-notes.html
---
 pkgs/by-name/qp/qpdf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index 82c7ded43f25..039da8e282b6 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qpdf";
-  version = "11.10.1";
+  version = "12.2.0";
 
   src = fetchFromGitHub {
     owner = "qpdf";
     repo = "qpdf";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-MkJpbAIoPZmsYupOjQKOwZomh/rUF+r/kKTdHfT5Dc8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tzOZVQ/XO2mWNtz3mFTdrpdD2PvvCwje5nbEyiIkcZw=";
   };
 
   outputs = [
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     mainProgram = "qpdf";
     platforms = lib.platforms.all;
-    changelog = "https://github.com/qpdf/qpdf/blob/v${finalAttrs.version}/ChangeLog";
+    changelog = "https://qpdf.readthedocs.io/en/${lib.versions.majorMinor finalAttrs.version}/release-notes.html";
     pkgConfigModules = [ "libqpdf" ];
   };
 })
