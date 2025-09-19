From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planify: 4.13.4 -> 4.14.0
Date: Fri, 19 Sep 2025 12:50:14 +0000
Message-ID: <444334.patch.49328727808c@nixpkgs.nixlore.dev>
In-Reply-To: <444334@nixpkgs.nixlore.dev>
References: <444334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444334/commits/49328727808c0e3582707c5d3c155256e35cc952
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alainm23/planify/compare/4.13.4...4.14.0
---
 pkgs/by-name/pl/planify/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index c760c307e9f0..bdda3c057760 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -22,19 +22,20 @@
   libportal-gtk4,
   libsecret,
   libsoup_3,
+  libspelling,
   sqlite,
   webkitgtk_6_0,
 }:
 
 stdenv.mkDerivation rec {
   pname = "planify";
-  version = "4.13.4";
+  version = "4.14.0";
 
   src = fetchFromGitHub {
     owner = "alainm23";
     repo = "planify";
     rev = version;
-    hash = "sha256-lHjMOpCr6ya0k5NMaiZW7jz0EGVUEADA7od87W8DcT8=";
+    hash = "sha256-QvCESTpHyT6Lu4z7b9DhjFu27PhQwgAo9FY7TMsKy18=";
   };
 
   nativeBuildInputs = [
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
     libportal-gtk4
     libsecret
     libsoup_3
+    libspelling
     sqlite
     webkitgtk_6_0
   ];
