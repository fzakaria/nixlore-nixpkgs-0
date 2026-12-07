From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] docker-compose: 5.7.1 -> 5.8.0
Date: Mon, 07 Dec 2026 13:05:50 +0000
Message-ID: <598759.patch.4ff410129a02@nixpkgs.nixlore.dev>
In-Reply-To: <598759@nixpkgs.nixlore.dev>
References: <598759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598759/commits/4ff410129a02309a0fa9224f287ff699a81dc750
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54d1a0458829c24349b1689aa1d6a32d7c00cff2)
---
 pkgs/by-name/do/docker-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
index 5cb685cf78b1..4ca1ab94602a 100644
--- a/pkgs/by-name/do/docker-compose/package.nix
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "docker-compose";
-  version = "5.7.1";
+  version = "5.8.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wLs2QPEP2lmB4rh5qktE4f7g1PefET5ftY9IgPzkSZs=";
+    hash = "sha256-6K4Bb1Qqah0O41eG0bFldBs6r7XNIBCV3x9JpZMnMs8=";
   };
 
-  vendorHash = "sha256-piqswZpDyIgiYhBFy0g+5tWgzBlahhcOYM7cFFbrAFE=";
+  vendorHash = "sha256-D7DahSav5KW2gBIiKgnZD1rRXG39jlwVkA23TqVs5AI=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
