From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openrazer: 3.12.3 -> 3.12.4
Date: Mon, 07 Sep 2026 02:35:48 +0000
Message-ID: <560750.patch.58560e51338c@nixpkgs.nixlore.dev>
In-Reply-To: <560750@nixpkgs.nixlore.dev>
References: <560750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560750/commits/58560e51338c820f05ef3b12500a37c461d47d19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openrazer/openrazer/releases/tag/v3.12.4
Diff: https://github.com/openrazer/openrazer/compare/v3.12.3...v3.12.4
(cherry picked from commit 41f150e4067ec749f10af587ee43891517c46fb9)
---
 pkgs/development/python-modules/openrazer/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openrazer/common.nix b/pkgs/development/python-modules/openrazer/common.nix
index 948ee9f4895d..4c621b8b538f 100644
--- a/pkgs/development/python-modules/openrazer/common.nix
+++ b/pkgs/development/python-modules/openrazer/common.nix
@@ -1,17 +1,18 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "3.12.3";
+  version = "3.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openrazer";
     repo = "openrazer";
     tag = "v${version}";
-    hash = "sha256-X1NPqbugBdxD5Nt9wIwQADV4CuydGLpgKhlNazVdrIY=";
+    hash = "sha256-WgDYs0ehnzWlX/wvfur0UhFLbZv7jZ6FMybqDaFDuLg=";
   };
 
   meta = {
     homepage = "https://openrazer.github.io/";
+    changelog = "https://github.com/openrazer/openrazer/releases/tag/${src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ evanjs ];
     platforms = lib.platforms.linux;
