From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkbashisms: 2.25.10 -> 2.26.18
Date: Sat, 05 Dec 2026 15:09:04 +0000
Message-ID: <597963.patch.a6dc4d06b4a4@nixpkgs.nixlore.dev>
In-Reply-To: <597963@nixpkgs.nixlore.dev>
References: <597963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597963/commits/a6dc4d06b4a479d3421f3fb2993a8665571fa9fd
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://salsa.debian.org/debian/devscripts/-/blob/v2.26.18/debian/changelog
---
 pkgs/by-name/ch/checkbashisms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkbashisms/package.nix b/pkgs/by-name/ch/checkbashisms/package.nix
index d0f6f3e1ff69..fcf3dd6ada0e 100644
--- a/pkgs/by-name/ch/checkbashisms/package.nix
+++ b/pkgs/by-name/ch/checkbashisms/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "checkbashisms";
-  version = "2.25.10";
+  version = "2.26.18";
 
   src = fetchurl {
     url = "mirror://debian/pool/main/d/devscripts/devscripts_${finalAttrs.version}.tar.xz";
-    hash = "sha256-pEzXrKV/bZbYG7j5QXjRDATZRGLt0fhdpwTDbCoKcus=";
+    hash = "sha256-0VXJht7RWMk61s3plR2TMw7TzGZlRZnOmkeAx83Rl/E=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
