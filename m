From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libHX: 5.2 -> 5.3
Date: Mon, 02 Feb 2026 19:23:05 +0000
Message-ID: <486361.patch.34dda3bb2e7d@nixpkgs.nixlore.dev>
In-Reply-To: <486361@nixpkgs.nixlore.dev>
References: <486361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486361/commits/34dda3bb2e7d3c3f1af47366abf58b830c74b82e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libHX/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libHX/package.nix b/pkgs/by-name/li/libHX/package.nix
index ef813680172c..f4da20d36771 100644
--- a/pkgs/by-name/li/libHX/package.nix
+++ b/pkgs/by-name/li/libHX/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libHX";
-  version = "5.2";
+  version = "5.3";
 
   src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "libhx";
-    hash = "sha256-z1/D5dkcDc2VIoGCvunUYsLGq3AV6jZ01Edf1vuUx9o=";
+    hash = "sha256-q9cIZhQx1BjD7Py0VEevKwFflJ1cdFn9RcW6q52t/h8=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
