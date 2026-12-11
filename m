From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rundeck: 6.3.0 -> 6.4.0
Date: Fri, 11 Dec 2026 10:57:03 +0000
Message-ID: <600728.patch.d08d4a071cc5@nixpkgs.nixlore.dev>
In-Reply-To: <600728@nixpkgs.nixlore.dev>
References: <600728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600728/commits/d08d4a071cc551018141775b6b75eccb43b0c8c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01e71387ae2cd5a8ff6a247b48495ba955da1a37)
---
 pkgs/by-name/ru/rundeck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index b48e3631fc8d..573c65cfb61a 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rundeck";
-  version = "6.3.0-20261022";
+  version = "6.4.0-20261209";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-${finalAttrs.version}.war/artifacts/rundeck-${finalAttrs.version}.war/download?distro_version_id=167";
-    hash = "sha256-VKuB3jZCxKh6o6586mSLbgGd9T5o4p1cRlOZEa84+Y8=";
+    hash = "sha256-/n3UaK4meOvZk0LW8BwFRxMquxMMgqCCu/hNpk+z6KE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
