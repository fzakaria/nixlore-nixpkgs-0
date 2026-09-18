From: "Holiu618" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot: 1.26.3 -> 1.26.5
Date: Fri, 18 Sep 2026 13:59:49 +0000
Message-ID: <564598.patch.620469d701c4@nixpkgs.nixlore.dev>
In-Reply-To: <564598@nixpkgs.nixlore.dev>
References: <564598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564598/commits/620469d701c4739ed10e5eef6eab6cdc08f8d7bc
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coroot/coroot/compare/v1.26.3...v1.26.5
---
 pkgs/by-name/co/coroot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index ce51e201ff35..9c35dbb77ea1 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "coroot";
-  version = "1.26.3";
+  version = "1.26.5";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FRrtfbDS1qygHZp6tP7VnNob4V3IMJ9acG1HM27uxPY=";
+    hash = "sha256-2sxP/SKp+cuzGB/1OxxIBgomGxfpGcS8l8jEuUexTuA=";
   };
 
-  vendorHash = "sha256-qKqfPRmp9hdlug9O90R5zRgslHOANcxGBoEzFipf7+w=";
+  vendorHash = "sha256-QB5jz+ks9naRM7KvlxXUkMcTTtmy0SQXkfxGx/vh3W4=";
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/front";
     hash = "sha256-QFuEdsyQUmvFGXGBJyOd5UKJv7JEWQ24YM3BwTMUNGU=";
