From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evhz: unstable-2021-09-20 -> unstable-2025-10-09
Date: Sun, 04 Jan 2026 13:53:08 +0000
Message-ID: <476858.patch.066a8e502cf6@nixpkgs.nixlore.dev>
In-Reply-To: <476858@nixpkgs.nixlore.dev>
References: <476858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476858/commits/066a8e502cf6d65a18597c54b466791d9334619a
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes gcc15 compile error, see https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/by-name/ev/evhz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ev/evhz/package.nix b/pkgs/by-name/ev/evhz/package.nix
index 127ec3de9d57..73402ef22935 100644
--- a/pkgs/by-name/ev/evhz/package.nix
+++ b/pkgs/by-name/ev/evhz/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "evhz";
-  version = "unstable-2021-09-20";
+  version = "unstable-2025-10-09";
 
   src = fetchFromSourcehut {
     owner = "~iank";
     repo = "evhz";
-    rev = "35b7526e0655522bbdf92f6384f4e9dff74f38a0";
-    hash = "sha256-lC0CeN9YVhkSiooC59Dbom811jHvPDQcYl+KADUwVdQ=";
+    rev = "189e6c22a9acb01b6eea26659f6944e60f6cb3d8";
+    hash = "sha256-p2KH5wpw8PpsICutUnwrKmKPtQ/MauWb+DY55WIJPkE=";
   };
 
   buildPhase = "gcc -o evhz evhz.c";
