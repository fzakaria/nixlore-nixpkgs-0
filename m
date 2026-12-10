From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] gitlab-ci-verify: 2.12.0 -> 3.0.0
Date: Thu, 10 Dec 2026 17:36:27 +0000
Message-ID: <600436.patch.a49e7682ece1@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/a49e7682ece1e7d0bf887bff563e49e3cf4f128c
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-verify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-verify/package.nix b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
index 14a337d07f32..c33740d6dba5 100644
--- a/pkgs/by-name/gi/gitlab-ci-verify/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-ci-verify";
-  version = "2.12.0";
+  version = "3.0.0";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "timo-reymann";
     repo = "gitlab-ci-verify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0qizXhmKAn2G6DQogfJXjmnpqJaVHT/t875/ATT01ho=";
+    hash = "sha256-7Q0yO3/MOjz/aA/fAL4B9K+2Cw5xAxuldDjarlDEhOI=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-RVliyRO9r1qz8y8a8hNIKW546ntw6wg3uRfskIzHmCU=";
+  vendorHash = "sha256-Ie/IgbFlz838KfBi7Teqy6V0Mpl8b6PnBL8GzM9juHI=";
 
   ldflags = [
     "-s"
