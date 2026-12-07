From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] docker-compose: 5.8.0 -> 5.8.1
Date: Mon, 07 Dec 2026 13:05:51 +0000
Message-ID: <598759.patch.95182ebd448e@nixpkgs.nixlore.dev>
In-Reply-To: <598759@nixpkgs.nixlore.dev>
References: <598759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598759/commits/95182ebd448e94e25ec53776e2afd3caa5117f86
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 045eb6ba28b04f26a8b08b91dbe63d96e6ecb190)
---
 pkgs/by-name/do/docker-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
index 4ca1ab94602a..5abcfe9bec3c 100644
--- a/pkgs/by-name/do/docker-compose/package.nix
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "docker-compose";
-  version = "5.8.0";
+  version = "5.8.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6K4Bb1Qqah0O41eG0bFldBs6r7XNIBCV3x9JpZMnMs8=";
+    hash = "sha256-hleIeo97e1dQpiaJtuiZWt67kr8iK3QlosalOhT/mHk=";
   };
 
-  vendorHash = "sha256-D7DahSav5KW2gBIiKgnZD1rRXG39jlwVkA23TqVs5AI=";
+  vendorHash = "sha256-d4xqs/Yr+zX1seKrMcL7yRvpb98KeipCEctLhPteRkU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
