From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_03/16]_h2o:_2.3.0-rolling-2026-05-28_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-05-29?=
Date: Tue, 21 Jul 2026 14:43:12 +0000
Message-ID: <544241.patch.13d8be863a95@nixpkgs.nixlore.dev>
In-Reply-To: <544241@nixpkgs.nixlore.dev>
References: <544241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544241/commits/13d8be863a9558f6b43cb736f07d551227955cd1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80af164903e1e001cf53cd21bc92d9e79dc6b6ac)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index dde25bc993f8..5c447ed2c146 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-05-28";
+  version = "2.3.0-rolling-2026-05-29";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "11b0cfa2771e3ccad4a852e72473e4e278ab1de7";
-    hash = "sha256-uqzjq0+SmmdjNIFU0lrQ1JVZJISBdEqo8nTuEGIp7hI=";
+    rev = "8dc37cb1e6171f7f772667618ea440696fed82c3";
+    hash = "sha256-tLHo8UXgef6rN/mBSwNIk7S2C4ZrweFTGUjjRw1S7KY=";
   };
 
   outputs = [
