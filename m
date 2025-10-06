From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xformers: 0.0.30 -> 0.0.33.post2
Date: Mon, 06 Oct 2025 12:55:24 +0000
Message-ID: <449126.patch.aac6c0c69330@nixpkgs.nixlore.dev>
In-Reply-To: <449126@nixpkgs.nixlore.dev>
References: <449126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449126/commits/aac6c0c69330641fad067a6c8f332b56550bd251
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xformers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index a39f5154cf3d..58badb86762c 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -34,7 +34,7 @@ let
 
   # version 0.0.32.post2 was confirmed to break CUDA.
   # Remove this note once the latest published revision "just works".
-  version = "0.0.30";
+  version = "0.0.33.post2";
 in
 buildPythonPackage {
   pname = "xformers";
@@ -46,7 +46,7 @@ buildPythonPackage {
     repo = "xformers";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-ozaw9z8qnGpZ28LQNtwmKeVnrn7KDWNeJKtT6g6Q/W0=";
+    hash = "sha256-5fScsdpO4nAISGWl8GOWyY/OpzeRKkTPi3hv9grOK9U=";
   };
 
   patches = [ ./0001-fix-allow-building-without-git.patch ];
