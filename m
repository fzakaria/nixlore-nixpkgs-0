From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: build with nodejs_24
Date: Wed, 04 Nov 2026 08:33:26 +0000
Message-ID: <583097.patch.f0880004cba7@nixpkgs.nixlore.dev>
In-Reply-To: <583097@nixpkgs.nixlore.dev>
References: <583097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583097/commits/f0880004cba7ea2e25b09185e41af3792b3f8415
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 22 will reach end-of-life during the 26.11 release.

(cherry picked from commit 7ac30b35b0c493dbb261a669f929366959d1cf5d)
---
 pkgs/by-name/gi/gitlab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index 626c8a6afa89..14b78761dce3 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -11,7 +11,7 @@
   makeWrapper,
   net-tools,
   nixosTests,
-  nodejs_22,
+  nodejs_24,
   ruby_3_3,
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
