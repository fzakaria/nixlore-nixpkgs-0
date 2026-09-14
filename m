From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkding: 1.46.2 -> 1.47.0
Date: Mon, 14 Sep 2026 14:16:55 +0000
Message-ID: <563227.patch.d05b0d37da81@nixpkgs.nixlore.dev>
In-Reply-To: <563227@nixpkgs.nixlore.dev>
References: <563227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563227/commits/d05b0d37da815fa167a6744d6f264af8ed6b853a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sissbruecker/linkding/releases/tag/v1.47.0
---
 pkgs/by-name/li/linkding/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
index 188700c366f4..1e1fe76fa5ab 100644
--- a/pkgs/by-name/li/linkding/package.nix
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -14,7 +14,7 @@
   uwsgi,
 }:
 let
-  version = "1.46.2";
+  version = "1.47.0";
 
   python = python3.override {
     self = python;
@@ -77,7 +77,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     owner = "sissbruecker";
     repo = "linkding";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d/APoPxlrsvBqWGOSYLzLPfCgZd4PRPNh/zxcFnvCRA=";
+    hash = "sha256-TvcUD4GHQCjIk3nxGi/X82NECTsecUiK/axITrsNyVM=";
   };
 
   __structuredAttrs = true;
@@ -121,7 +121,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     pname = "${finalAttrs.pname}-ui";
     src = finalAttrs.src;
 
-    npmDepsHash = "sha256-XBrB2TaQe9I5bglsQ2BZLHAopx4DTkCjCCTD9vTfpgU=";
+    npmDepsHash = "sha256-bSDQLo/gNRikY1EqQn3XizH2xnTVNz5H6ox+4w8PVFs=";
 
     installPhase = ''
       runHook preInstall
