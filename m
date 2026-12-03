From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: 2.5.6 -> 2.5.7
Date: Thu, 03 Dec 2026 10:31:57 +0000
Message-ID: <597016.patch.3b4277c4c523@nixpkgs.nixlore.dev>
In-Reply-To: <597016@nixpkgs.nixlore.dev>
References: <597016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597016/commits/3b4277c4c52337a9acef3e19ab14bd7aa0b2a8a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ceb3580da5e24eef0357f8bb7f63d4be95cbebae)
---
 pkgs/by-name/sp/sparrow/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index b1ae8d9adb02..e8f8920cf663 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "2.5.6";
+  version = "2.5.7";
 
   openjdk = zulu25.override { enableJavaFX = true; };
 
@@ -53,8 +53,8 @@ let
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
     hash =
       {
-        x86_64-linux = "sha256-YIWhaob+tIpjf6afDsSpLhsMHw7bS6dtZ3oKFYmE7xU=";
-        aarch64-linux = "sha256-vSpAPsWgOUN/D/OelrHiluSloDj5WGk2hskEPIP1zks=";
+        x86_64-linux = "sha256-iipIIBAOFVP20d9F2sGjt/81OQORgFfQeWN076Yhc4s=";
+        aarch64-linux = "sha256-0f0/tOhneHPLFCEd9phWxo8sbb+iiMfrHebWBJXvvug=";
       }
       ."${stdenvNoCC.hostPlatform.system}";
 
@@ -85,12 +85,12 @@ let
 
   manifest = fetchurl {
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt";
-    hash = "sha256-6EvoaVgK4/tgo9BfvoTHA2CNSDrYiJ3w2OieNMRGwZs=";
+    hash = "sha256-h00flawPpX3fizaZejUGKAo/O6OsMWP+k7P/uwgsQBA=";
   };
 
   manifestSignature = fetchurl {
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt.asc";
-    hash = "sha256-XTYOOG4pwmLU1Xtdg3yZSJ1rW+HBEFhZEfpY/Z66IQM=";
+    hash = "sha256-s/c9xkOKN7FadK9Bf1r0CkTA5gtFoB5dUkDHeQ42MvQ=";
   };
 
   publicKey = ./publickey.asc;
