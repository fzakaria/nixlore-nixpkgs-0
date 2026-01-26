From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.bitmap: 1.1.1 -> 1.1.2
Date: Mon, 26 Jan 2026 12:52:12 +0000
Message-ID: <483998.patch.c15247b0f536@nixpkgs.nixlore.dev>
In-Reply-To: <483998@nixpkgs.nixlore.dev>
References: <483998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483998/commits/c15247b0f536b8ae38939036a01dc6878c84ef79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitmap/package.nix b/pkgs/by-name/bi/bitmap/package.nix
index a5dbc42e9daf..53e707cf1445 100644
--- a/pkgs/by-name/bi/bitmap/package.nix
+++ b/pkgs/by-name/bi/bitmap/package.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitmap";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "bitmap";
     tag = "bitmap-${finalAttrs.version}";
-    hash = "sha256-UZxPc19jAqvJPwZSMf4seqxJNHeLOXA8bXh4y6D4gRE=";
+    hash = "sha256-sQDt1zCxJ5kZ4kLVi1Wxrf7JiT721n2Sl6gNv3xZ0ts=";
   };
 
   strictDeps = true;
