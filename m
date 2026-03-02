From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] perlPackages.Mouse: 2.5.11 -> 2.6.1
Date: Mon, 02 Mar 2026 09:01:59 +0000
Message-ID: <495754.patch.4c384f1bc9cb@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/4c384f1bc9cb94218fb8b04ae8556826a507214a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f05984d975c3..de2869c73298 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25099,12 +25099,13 @@ with self;
 
   Mouse = buildPerlModule {
     pname = "Mouse";
-    version = "2.5.11";
+    version = "2.6.1";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SK/SKAJI/Mouse-v2.5.11.tar.gz";
-      hash = "sha256-4qDQkwGQwhpES5YHk6ouNp7yih3QuPNIKXlfhqGRWVY=";
+      url = "mirror://cpan/authors/id/S/SK/SKAJI/Mouse-v2.6.1.tar.gz";
+      hash = "sha256-qs+6G/xvn4nY7LJtq4aU8lav5E62dQaDGHWWmLtH4po=";
     };
     buildInputs = [
+      ModuleBuild
       ModuleBuildXSUtil
       TestException
       TestFatal
