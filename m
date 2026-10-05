From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_yaziPlugins.easyjump:_3.0.0_=E2=86=92_5.0.0?=
Date: Mon, 05 Oct 2026 09:14:39 +0000
Message-ID: <570446.patch.210d93652036@nixpkgs.nixlore.dev>
In-Reply-To: <570446@nixpkgs.nixlore.dev>
References: <570446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570446/commits/210d93652036fc86da70320bf1e53972ef4555c2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/mikavilpas/easyjump.yazi/compare/62c81a4dac75780d28ada9db366f84d4f3cf6d88...73938982ebc4fde19fd6401f1d5d7548a5aa1f92
---
 pkgs/by-name/ya/yazi/plugins/easyjump/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
index 1c7cf382aab7..f09191ba752f 100644
--- a/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
@@ -6,13 +6,13 @@
 
 mkYaziPlugin {
   pname = "easyjump.yazi";
-  version = "3.0.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "mikavilpas";
     repo = "easyjump.yazi";
-    tag = "v3.0.0";
-    hash = "sha256-ecrBur2bTV805WR5JS8xx01Fn/Y6JLwuZJK8Xvl2kgc=";
+    tag = "v5.0.0";
+    hash = "sha256-DVFh4JeXJlpw3BYQEyXMqSPx4pEGhvJ8H7SdfX/ml1E=";
   };
 
   sourceRoot = "source/easyjump.yazi";
