From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: switch to ruby_3_4
Date: Fri, 23 Oct 2026 19:56:36 +0000
Message-ID: <578018.patch.17eca9a7436a@nixpkgs.nixlore.dev>
In-Reply-To: <578018@nixpkgs.nixlore.dev>
References: <578018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578018/commits/17eca9a7436aede575882bcf775d19ab94d70d8f
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d0d5ce92f3f05cd200e7ee17830561495469319)
---
 pkgs/by-name/gi/gitlab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index b1ebf3b39840..1a93f38219fd 100644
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
