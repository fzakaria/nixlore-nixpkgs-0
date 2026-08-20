From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_13/13]_yaziPlugins.easyjump:_2.0.0_=E2=86=92_3.0.0?=
Date: Thu, 20 Aug 2026 20:19:24 +0000
Message-ID: <554809.patch.0632fa316f70@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/0632fa316f70c8fc8b5a3cb4c63ffc6bd6299591
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/mikavilpas/easyjump.yazi/compare/7c4056ec691c4da9c16dc98802366782e5e012a5...62c81a4dac75780d28ada9db366f84d4f3cf6d88
---
 pkgs/by-name/ya/yazi/plugins/easyjump/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
index 02bc1d5822e6..1c7cf382aab7 100644
--- a/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
@@ -6,13 +6,13 @@
 
 mkYaziPlugin {
   pname = "easyjump.yazi";
-  version = "2.0.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "mikavilpas";
     repo = "easyjump.yazi";
-    rev = "7c4056ec691c4da9c16dc98802366782e5e012a5";
-    hash = "sha256-uJRxk7kF0qn6WSP/2WhNnQK3kvsaUJfAozOGweSXiDA=";
+    tag = "v3.0.0";
+    hash = "sha256-ecrBur2bTV805WR5JS8xx01Fn/Y6JLwuZJK8Xvl2kgc=";
   };
 
   sourceRoot = "source/easyjump.yazi";
