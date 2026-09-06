From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libp11: 0.4.18 -> 0.4.20-unstable-2026-09-03
Date: Sun, 06 Sep 2026 15:52:54 +0000
Message-ID: <560585.patch.5d06a989b680@nixpkgs.nixlore.dev>
In-Reply-To: <560585@nixpkgs.nixlore.dev>
References: <560585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560585/commits/5d06a989b6801f28b0a85abdbe9bf89def16e491
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains fix for https://github.com/OpenSC/libp11/issues/676
Required for https://github.com/NixOS/nixpkgs/pull/550650

Changelog: https://github.com/OpenSC/libp11/blob/fa48b0a9ee634b4c6721094840575c7f6d1f498e/NEWS
---
 pkgs/by-name/li/libp11/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
index 62d90524f21a..cf2f442a76a4 100644
--- a/pkgs/by-name/li/libp11/package.nix
+++ b/pkgs/by-name/li/libp11/package.nix
@@ -11,15 +11,15 @@
   libp11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libp11";
-  version = "0.4.18";
+  version = "0.4.20-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "OpenSC";
     repo = "libp11";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-bvVUiv8y5c0P9fHAFs1JX3V7xsorbKUmm0qt3l2SoQQ=";
+    rev = "fa48b0a9ee634b4c6721094840575c7f6d1f498e";
+    hash = "sha256-/MtiuI8jipI9AfQCnCLAHbqMLqY7+s+TWkcjB7c3ZGU=";
   };
 
   configureFlags = [
