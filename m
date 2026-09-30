From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.picodrive: 0-unstable-2026-09-04 -> 0-unstable-2026-09-26
Date: Wed, 30 Sep 2026 13:33:39 +0000
Message-ID: <568664.patch.4cca6a9312cc@nixpkgs.nixlore.dev>
In-Reply-To: <568664@nixpkgs.nixlore.dev>
References: <568664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568664/commits/4cca6a9312cc5ce5dd75536aafe5220953eae938
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/picodrive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/picodrive.nix b/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
index 96f13a8eb651..fc0969173616 100644
--- a/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "picodrive";
-    rev = "ab021146b70eef7ec0ac2afe06a94e9b4c16ef74";
-    hash = "sha256-Iza5jKZjLfnqcbbDw9vYLRfl7/++0SoQKBQ15cBYiIo=";
+    rev = "1890c2932234c9d30f4cd3851d02228baae8f09e";
+    hash = "sha256-WJfg7a+FeOsqk0Hynf3qBbR0JSzYKj1J+ee8fFzY/zE=";
     fetchSubmodules = true;
   };
 
