From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.systemtap: 5.2 -> 5.3
Date: Sat, 19 Jul 2025 21:50:44 +0000
Message-ID: <426769.patch.8c082fbce506@nixpkgs.nixlore.dev>
In-Reply-To: <426769@nixpkgs.nixlore.dev>
References: <426769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426769/commits/8c082fbce50631ee503a9d15b14c0e43ebbadb32
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://inbox.sourceware.org/systemtap/20250502190948.GA5932@redhat.com/T/#u
---
 pkgs/development/tools/profiling/systemtap/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index 7f52af9b4b34..d0b2decbc7a9 100644
--- a/pkgs/development/tools/profiling/systemtap/default.nix
+++ b/pkgs/development/tools/profiling/systemtap/default.nix
@@ -6,6 +6,7 @@
   runCommand,
   makeWrapper,
   cpio,
+  boost,
   elfutils,
   kernel,
   gnumake,
@@ -18,8 +19,8 @@ let
   ## fetchgit info
   url = "git://sourceware.org/git/systemtap.git";
   rev = "release-${version}";
-  hash = "sha256-SUPNarZW8vdK9hQaI2kU+rfKWIPiXB4BvJvRNC1T9tU=";
-  version = "5.2";
+  hash = "sha256-W9iJ+hyowqgeq1hGcNQbvPfHpqY0Yt2W/Ng/4p6asxc=";
+  version = "5.3";
 
   inherit (kernel) stdenv;
 
@@ -35,6 +36,7 @@ let
       python3.pkgs.setuptools
     ];
     buildInputs = [
+      boost
       elfutils
       gettext
       python3
