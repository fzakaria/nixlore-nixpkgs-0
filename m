From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/5]_yaziPlugins.git:_0-unstable-2026-05-09_=E2=86=92_0-?= =?utf-8?q?unstable-2026-08-03?=
Date: Wed, 05 Aug 2026 17:26:33 +0000
Message-ID: <549600.patch.f85caaa5fa72@nixpkgs.nixlore.dev>
In-Reply-To: <549600@nixpkgs.nixlore.dev>
References: <549600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549600/commits/f85caaa5fa725d691a75d1a678b38bbbe33939d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/1db18bb5a1c962f95873654a7af1202abb98da60...b9598e6cbe721aa29bf64836ce314584cfeb58fc
---
 pkgs/by-name/ya/yazi/plugins/git/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/git/default.nix b/pkgs/by-name/ya/yazi/plugins/git/default.nix
index afc64890533c..8e32a13a1f98 100644
--- a/pkgs/by-name/ya/yazi/plugins/git/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/git/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "git.yazi";
-  version = "0-unstable-2026-05-09";
+  version = "0-unstable-2026-08-03";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "1db18bb5a1c962f95873654a7af1202abb98da60";
-    hash = "sha256-kcZGQB8Dfon8OipuAcNnCeRgTp/S0mQokADkuvEG4Lc=";
+    rev = "b9598e6cbe721aa29bf64836ce314584cfeb58fc";
+    hash = "sha256-mrQq3r1dzM3DmEyke8CvSLbacgLQ4tNiqYHCOyXaqp0=";
   };
 
   meta = {
