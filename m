From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zip-zstd-rar: 26.02-v1.5.7-R2 -> 26.05-v1.5.7-R1
Date: Mon, 02 Nov 2026 22:14:29 +0000
Message-ID: <582432.patch.1d8cf0f411ad@nixpkgs.nixlore.dev>
In-Reply-To: <582432@nixpkgs.nixlore.dev>
References: <582432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582432/commits/1d8cf0f411ad95f5eddc68a6605ac0e15bee0777
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zip-zstd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_7/_7zip-zstd/package.nix b/pkgs/by-name/_7/_7zip-zstd/package.nix
index c4af95b5d3b3..b2d8be9447db 100644
--- a/pkgs/by-name/_7/_7zip-zstd/package.nix
+++ b/pkgs/by-name/_7/_7zip-zstd/package.nix
@@ -17,7 +17,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "7zip-zstd";
-  version = "26.02-v1.5.7-R2";
+  version = "26.05-v1.5.7-R1";
   inherit (_7zz) setupHook;
 
   src = fetchFromGitHub {
@@ -26,9 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash =
       if enableUnfree then
-        "sha256-Y1l+PiZyHZX4KnqANogn4iVhhEjsezGckkeXtO0RHDY="
+        "sha256-LL0Ve2k6mwr1TZmEcUJ+QLgqznvfEUbWFL5N9OXN2rU="
       else
-        "sha256-0m4Q4920/tIatY28E5d89hYvp6Z0zE2v55rUSwig1+0=";
+        "sha256-9SvjpHUsRFZIgP7rWxCFYcHtttHwsgTkz7GXqXWx4qk=";
     # remove the unRAR related code from the src drv
     # > the license requires that you agree to these use restrictions,
     # > or you must remove the software (source and binary) from your hard disks
