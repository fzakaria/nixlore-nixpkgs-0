From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_yaziPlugins.sshfs:_2.1.1_=E2=86=92_2.1.2?=
Date: Mon, 09 Nov 2026 16:19:07 +0000
Message-ID: <585556.patch.d704f31c47b2@nixpkgs.nixlore.dev>
In-Reply-To: <585556@nixpkgs.nixlore.dev>
References: <585556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585556/commits/d704f31c47b2d1dd4312c545c0f25bd5fe98acf5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/uhs-robert/sshfs.yazi/compare/a8b8903c0da5a4febe91713108a9b0c8a2749475...2113cf61b6254b70fdcb456d9db2fb2b25302549
---
 pkgs/by-name/ya/yazi/plugins/sshfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
index 2ced2e0ad97c..e75a7495d51f 100644
--- a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin (finalAttrs: {
   pname = "sshfs.yazi";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "uhs-robert";
     repo = "sshfs.yazi";
-    tag = "v2.1.1";
-    hash = "sha256-RYZ0wFkYfR/TfYntRipNPvpSl4gvtmNukLBQONRk1jU=";
+    tag = "v2.1.2";
+    hash = "sha256-409c6MJdzvjymZfM4mNSNi1kCYg/h4SQZAlSrKEyQpc=";
   };
 
   meta = {
