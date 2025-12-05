From: =?utf-8?q?Joscha_G=C3=B6tzer?= <joscha.goetzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 1.0.126 -> 1.0.133
Date: Fri, 05 Dec 2025 00:41:06 +0000
Message-ID: <467958.patch.9468d171066f@nixpkgs.nixlore.dev>
In-Reply-To: <467958@nixpkgs.nixlore.dev>
References: <467958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467958/commits/9468d171066ff957cd957b3cbcc037b4aec69244
X-GitHub-Login: JosXa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index bbc6bcbdc89d..af2842df863b 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -13,12 +13,12 @@
 }:
 let
   pname = "opencode";
-  version = "1.0.126";
+  version = "1.0.133";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
     tag = "v${version}";
-    hash = "sha256-eW/+MoGh5V1t+4m+EDAm7dhTwJ+yqYmbLkZ9blYeXqQ=";
+    hash = "sha256-aWzNnu7ZZovgIYQ59ErC/fKpenoFq/wcoizeQ5Ilnq8=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -70,7 +70,7 @@ let
     # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-/AP7wVUGO/LlYaQPglYIZ3/w0WKuO25PZNWEV7lKjGM=";
+    outputHash = "sha256-sZNJOkMDw2/rO95oVKrMKfV86Of8qFzb6elFLppSRsI=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
