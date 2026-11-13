From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devbox: 0.18.4 -> 0.21.0
Date: Fri, 13 Nov 2026 13:11:02 +0000
Message-ID: <587671.patch.0b269c599aa9@nixpkgs.nixlore.dev>
In-Reply-To: <587671@nixpkgs.nixlore.dev>
References: <587671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587671/commits/0b269c599aa988bc8601969bd8a2c76577170362
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jetify-com/devbox/releases/tag/0.21.0
Diff: https://github.com/jetify-com/devbox/compare/0.18.4...0.21.0

Assisted-by: Crush (copilot/gemini-4-carbon)
---
 pkgs/by-name/de/devbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devbox/package.nix b/pkgs/by-name/de/devbox/package.nix
index b113a2f7b2fd..448acd2bef5f 100644
--- a/pkgs/by-name/de/devbox/package.nix
+++ b/pkgs/by-name/de/devbox/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "devbox";
-  version = "0.18.4";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "jetify-com";
     repo = "devbox";
     tag = finalAttrs.version;
-    hash = "sha256-4qW4jVBYap1WH3I77fDH8HI0yRJc1EVHzheqQQwClI4=";
+    hash = "sha256-TM9qylIKMxTdRWm3PwAN3Ok1+0jiaDWaAfR6SO3nNmg=";
   };
 
   ldflags = [
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   # integration tests want file system access
   doCheck = false;
 
-  vendorHash = "sha256-pA1wSCNEeGPUIXfqvrMoPtIT7NsB08PUSD4L3zq3amw=";
+  vendorHash = "sha256-HSWDqEGmqZtkQHw96lYewQFDBWt7zbV3xtFXyf07llM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
