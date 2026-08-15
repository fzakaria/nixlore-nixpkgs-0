From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkding: 1.45.0 -> 1.46.1
Date: Sat, 15 Aug 2026 18:14:03 +0000
Message-ID: <553052.patch.ba0799352da2@nixpkgs.nixlore.dev>
In-Reply-To: <553052@nixpkgs.nixlore.dev>
References: <553052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553052/commits/ba0799352da2d2f209207a5233a0a140996c7c49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkding/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
index 920942e394b6..7af28af634e5 100644
--- a/pkgs/by-name/li/linkding/package.nix
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -14,7 +14,7 @@
   uwsgi,
 }:
 let
-  version = "1.45.0";
+  version = "1.46.1";
 
   python = python3.override {
     self = python;
@@ -77,7 +77,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     owner = "sissbruecker";
     repo = "linkding";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iGvUKmOPL0akfR52hzSGH6wu06/WP9ygiQ/HxsmrYWg=";
+    hash = "sha256-1tXWbcG4lKquI02nYw+CVKJWyCWbD3m5/ieRgbhtQnE=";
   };
 
   __structuredAttrs = true;
@@ -121,7 +121,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     pname = "${finalAttrs.pname}-ui";
     src = finalAttrs.src;
 
-    npmDepsHash = "sha256-zUMgl+h0BPm9QzGi1WZG8f0tDoYk8p+Al3q6uEKXqLk=";
+    npmDepsHash = "sha256-XBrB2TaQe9I5bglsQ2BZLHAopx4DTkCjCCTD9vTfpgU=";
 
     installPhase = ''
       runHook preInstall
