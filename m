From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_yaziPlugins.sshfs:_2.1.0_=E2=86=92_2.1.1?=
Date: Thu, 24 Sep 2026 20:18:17 +0000
Message-ID: <566622.patch.57604bd7706f@nixpkgs.nixlore.dev>
In-Reply-To: <566622@nixpkgs.nixlore.dev>
References: <566622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566622/commits/57604bd7706fcd30c436b1a76d67db3bd1b00103
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/uhs-robert/sshfs.yazi/compare/b770d7323af8847e13c0b8af18044493e7b43a1f...a8b8903c0da5a4febe91713108a9b0c8a2749475
---
 pkgs/by-name/ya/yazi/plugins/sshfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
index b2e8bffc6d6f..2ced2e0ad97c 100644
--- a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin (finalAttrs: {
   pname = "sshfs.yazi";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "uhs-robert";
     repo = "sshfs.yazi";
-    tag = "v2.1.0";
-    hash = "sha256-02LzKNptzs6o+YPGJRyYCly/Xqzi/5mvVBS+b28nY6U=";
+    tag = "v2.1.1";
+    hash = "sha256-RYZ0wFkYfR/TfYntRipNPvpSl4gvtmNukLBQONRk1jU=";
   };
 
   meta = {
