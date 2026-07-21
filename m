From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_06/16]_h2o:_2.3.0-rolling-2026-06-10_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-06-16?=
Date: Tue, 21 Jul 2026 14:43:15 +0000
Message-ID: <544241.patch.6ab5f6eb1fec@nixpkgs.nixlore.dev>
In-Reply-To: <544241@nixpkgs.nixlore.dev>
References: <544241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544241/commits/6ab5f6eb1fecd59ba34345fbbf2ebb8855fd6a37
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b18fdf6106422a019b7d6df68d84be576decde90)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 3b2c05da207d..5006a26827a7 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-06-10";
+  version = "2.3.0-rolling-2026-06-16";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "ed7899d1c234fd15d272a0ac6404ffbd89a3c772";
-    hash = "sha256-oT31ZuB0e8wkxovP/sbs52m396IG4mdh0tf8WBs8egA=";
+    rev = "293a78a96ad566b9a091177fb4279584239dc281";
+    hash = "sha256-rEpLW7mnPCuX4AUqhgmdSaiZoRtRx6pMwNompN4xLZU=";
   };
 
   outputs = [
