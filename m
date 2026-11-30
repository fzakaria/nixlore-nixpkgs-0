From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-verify: 2.11.15 -> 2.12.0
Date: Mon, 30 Nov 2026 14:50:57 +0000
Message-ID: <595597.patch.65aac04e7e72@nixpkgs.nixlore.dev>
In-Reply-To: <595597@nixpkgs.nixlore.dev>
References: <595597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595597/commits/65aac04e7e7263e8e1aa6304272aea90d06c30cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-verify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-verify/package.nix b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
index fa5e139de909..14a337d07f32 100644
--- a/pkgs/by-name/gi/gitlab-ci-verify/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-ci-verify";
-  version = "2.11.15";
+  version = "2.12.0";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "timo-reymann";
     repo = "gitlab-ci-verify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nczWqC68TIqpYNyyiK5DaGQGHpQAT/+Nxe6UTVEF87g=";
+    hash = "sha256-0qizXhmKAn2G6DQogfJXjmnpqJaVHT/t875/ATT01ho=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
