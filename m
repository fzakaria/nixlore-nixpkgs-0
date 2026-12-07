From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripplerx: 1.5.19 -> 1.5.20
Date: Mon, 07 Dec 2026 17:00:29 +0000
Message-ID: <598826.patch.007927151a9d@nixpkgs.nixlore.dev>
In-Reply-To: <598826@nixpkgs.nixlore.dev>
References: <598826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598826/commits/007927151a9dcb914682430d426146ef95bf1257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4145fadc3cd24bc8e1255a8dcf742b175891dd41)
---
 pkgs/by-name/ri/ripplerx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index ca0a7865b266..a813f26fdb3a 100644
--- a/pkgs/by-name/ri/ripplerx/package.nix
+++ b/pkgs/by-name/ri/ripplerx/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripplerx";
-  version = "1.5.19";
+  version = "1.5.20";
 
   src = fetchFromGitHub {
     owner = "tiagolr";
     repo = "ripplerx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YcrBJu7vLh8KZkds6OA48nhOHtZjRymxGrNmh7yTIxc=";
+    hash = "sha256-m+YGvcr6mEHdGYoWJRCFhgOj1okhHyah6++98JvUkmA=";
     fetchSubmodules = true;
   };
 
