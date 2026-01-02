From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_criterion:_2.4.2_=E2=86=92_2.4.3?=
Date: Fri, 02 Jan 2026 06:06:22 +0000
Message-ID: <476134.patch.550a4221f338@nixpkgs.nixlore.dev>
In-Reply-To: <476134@nixpkgs.nixlore.dev>
References: <476134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476134/commits/550a4221f338be6076b6298d365d660a42c5c355
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build failure with GCC 15.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/cr/criterion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index ee8814fdeea6..cf167ab5c2d2 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -38,14 +38,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "criterion";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "Criterion";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-5GH7AYjrnBnqiSmp28BoaM1Xmy8sPs1atfqJkGy3Yf0=";
+    hash = "sha256-X4m/uCyanS7HLtf6GyK4XuaT5i+HQt1PZC7gd813IVQ=";
   };
 
   nativeBuildInputs = [
