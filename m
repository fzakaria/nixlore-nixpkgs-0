From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.theodore: 0-unstable-2026-04-03 -> 0-unstable-2026-08-17
Date: Thu, 12 Nov 2026 10:57:25 +0000
Message-ID: <587125.patch.f806e3e12c33@nixpkgs.nixlore.dev>
In-Reply-To: <587125@nixpkgs.nixlore.dev>
References: <587125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587125/commits/f806e3e12c33e6dc60a8e051d3f93f5eac6279e0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the vendored src/libretro-common with a git
submodule, so fetch submodules.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/theodore.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/theodore.nix b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
index 37a2636edf2d..92a0a3ae00f7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/theodore.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
@@ -5,13 +5,14 @@
 }:
 mkLibretroCore {
   core = "theodore";
-  version = "0-unstable-2026-04-03";
+  version = "0-unstable-2026-08-17";
 
   src = fetchFromGitHub {
     owner = "Zlika";
     repo = "theodore";
-    rev = "121ae2513d3ee29f0aaf765a64dc086d57e7a4c7";
-    hash = "sha256-dEBjoxtX59J4pHMbLLlcJTh/R0458B9XkfvYHSGX89Q=";
+    rev = "4d469ce0f71ee046ceb78cdbf8e9f18364aaa918";
+    hash = "sha256-5QSbU35DrjwyJnVG5Fsy8VXTJiXuHU3iOmyD8/yzQX8=";
+    fetchSubmodules = true;
   };
 
   makefile = "Makefile";
