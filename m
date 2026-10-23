From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rundeck: 6.2.1 -> 6.3.0
Date: Fri, 23 Oct 2026 11:24:39 +0000
Message-ID: <577775.patch.08dfe19faa80@nixpkgs.nixlore.dev>
In-Reply-To: <577775@nixpkgs.nixlore.dev>
References: <577775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577775/commits/08dfe19faa8072d06a81db189ff9e661d53f4f94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f54345be59c8c2d2044d5e7144daa3d0ac2c128c)
---
 pkgs/by-name/ru/rundeck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index 83cb1f74319f..b48e3631fc8d 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rundeck";
-  version = "6.2.1-20260909";
+  version = "6.3.0-20261022";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-${finalAttrs.version}.war/artifacts/rundeck-${finalAttrs.version}.war/download?distro_version_id=167";
-    hash = "sha256-x0+IRTV7EQUvQFli7C59zNprOthfteNZbuEHdBz0Z+c=";
+    hash = "sha256-VKuB3jZCxKh6o6586mSLbgGd9T5o4p1cRlOZEa84+Y8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
