From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/7]_yaziPlugins.git:_0-unstable-2026-08-03_=E2=86=92_0-?= =?utf-8?q?unstable-2026-08-12?=
Date: Mon, 17 Aug 2026 09:56:36 +0000
Message-ID: <553590.patch.6b43d3673acf@nixpkgs.nixlore.dev>
In-Reply-To: <553590@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590/commits/6b43d3673acf7279ee49d233b65c62062204f86f
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/b9598e6cbe721aa29bf64836ce314584cfeb58fc...3f2b8822aa77f8699d70803ef1407ef7a2a77b0d
---
 pkgs/by-name/ya/yazi/plugins/git/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/git/default.nix b/pkgs/by-name/ya/yazi/plugins/git/default.nix
index 8e32a13a1f98..54785a47222d 100644
--- a/pkgs/by-name/ya/yazi/plugins/git/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/git/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "git.yazi";
-  version = "0-unstable-2026-08-03";
+  version = "0-unstable-2026-08-12";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "b9598e6cbe721aa29bf64836ce314584cfeb58fc";
-    hash = "sha256-mrQq3r1dzM3DmEyke8CvSLbacgLQ4tNiqYHCOyXaqp0=";
+    rev = "3f2b8822aa77f8699d70803ef1407ef7a2a77b0d";
+    hash = "sha256-ixdQLt8DJZRqoK4GqwaytxSrLGc+B5L+ILBs7eG6kLY=";
   };
 
   meta = {
