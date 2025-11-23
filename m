From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kup: 0.9.1 -> 0.10.0 and fix build
Date: Sun, 23 Nov 2025 21:37:50 +0000
Message-ID: <464390.patch.7916753ecc14@nixpkgs.nixlore.dev>
In-Reply-To: <464390@nixpkgs.nixlore.dev>
References: <464390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464390/commits/7916753ecc14013d32a58d8d8ed86a640fb22bf8
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kup/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/kup/default.nix b/pkgs/applications/misc/kup/default.nix
index 9e6d02bd47ab..5c51c9401baa 100644
--- a/pkgs/applications/misc/kup/default.nix
+++ b/pkgs/applications/misc/kup/default.nix
@@ -15,20 +15,21 @@
   kconfig,
   kinit,
   kjobwidgets,
+  kcmutils,
   plasma-framework,
   libgit2,
 }:
 
 stdenv.mkDerivation rec {
   pname = "kup";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "kup";
     owner = "system";
     rev = "kup-${version}";
-    sha256 = "1s180y6vzkxxcjpfdvrm90251rkaf3swzkjwdlpm6m4vnggq0hvs";
+    hash = "sha256-G/GXmcQI1OBnCE7saPHeHDAMeL2WR6nVttMlKV2e01I=";
   };
 
   nativeBuildInputs = [
@@ -50,6 +51,7 @@ stdenv.mkDerivation rec {
     kjobwidgets
     plasma-framework
     libgit2
+    kcmutils
   ];
 
   meta = with lib; {
