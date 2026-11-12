From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.10.6 -> 0.10.8
Date: Thu, 12 Nov 2026 11:17:20 +0000
Message-ID: <587138.patch.75e2f99c4712@nixpkgs.nixlore.dev>
In-Reply-To: <587138@nixpkgs.nixlore.dev>
References: <587138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587138/commits/75e2f99c47128c5ef71f3bdc9e579bd5c70dd096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 39d63c8c37ba..05b2a79433d8 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.10.6";
+  version = "0.10.8";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-g72pZR6XTOUq4csXvcCeEOE7X+tz6gq1f0/SQOO2/fs=";
+    hash = "sha256-PkGeisBPDiXsomRYQ6Qf3ECPy7JVON5nBMYamcgouBg=";
   };
 
   nativeBuildInputs = [
