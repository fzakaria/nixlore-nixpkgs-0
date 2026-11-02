From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: build with nodejs_24
Date: Mon, 02 Nov 2026 10:23:37 +0000
Message-ID: <582180.patch.7ac30b35b0c4@nixpkgs.nixlore.dev>
In-Reply-To: <582180@nixpkgs.nixlore.dev>
References: <582180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582180/commits/7ac30b35b0c493dbb261a669f929366959d1cf5d
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 22 will reach end-of-life during the 26.11 release.
---
 pkgs/by-name/gi/gitlab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index baf9d68ad7c0..a5f552548d26 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -11,7 +11,7 @@
   makeWrapper,
   net-tools,
   nixosTests,
-  nodejs_22,
+  nodejs_24,
   ruby_3_4,
   stdenv,
   tzdata,
@@ -289,7 +289,7 @@ let
     nativeBuildInputs = [
       rubyEnv.wrappedRuby
       rubyEnv.bundler
-      nodejs_22
+      nodejs_24
       git
       cacert
       yarnConfigHook
