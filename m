From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gitlab: switch to ruby_3_4
Date: Sat, 17 Oct 2026 22:28:03 +0000
Message-ID: <575425.patch.9d0d5ce92f3f@nixpkgs.nixlore.dev>
In-Reply-To: <575425@nixpkgs.nixlore.dev>
References: <575425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575425/commits/9d0d5ce92f3f05cd200e7ee17830561495469319
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index ac3602243dad..f6435c437c20 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -12,7 +12,7 @@
   net-tools,
   nixosTests,
   nodejs_22,
-  ruby_3_3,
+  ruby_3_4,
   stdenv,
   tzdata,
 
@@ -54,7 +54,7 @@ let
 
   rubyEnv = bundlerEnv rec {
     name = "gitlab-env-${version}";
-    ruby = ruby_3_3;
+    ruby = ruby_3_4;
     gemdir = ./rubyEnv;
     gemset = import (gemdir + "/gemset.nix") src;
     gemConfig = defaultGemConfig // {
