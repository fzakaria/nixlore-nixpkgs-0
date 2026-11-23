From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-wlr: 0.8.5 -> 0.9.0
Date: Mon, 23 Nov 2026 04:15:17 +0000
Message-ID: <591960.patch.b4f0ff391502@nixpkgs.nixlore.dev>
In-Reply-To: <591960@nixpkgs.nixlore.dev>
References: <591960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591960/commits/b4f0ff39150237fd6b6ea5bad9677cced257a534
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
index 79592fb0b9a3..658699556bab 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-wlr";
-  version = "0.8.5";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "emersion";
     repo = "xdg-desktop-portal-wlr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4q3FdqNIh3f0rf+6JKl7NmFN8gMbPFL0U5jIwnvh1P0=";
+    hash = "sha256-ZfqItKmh/z1LK8XdfdQxxV4FsKdyGGFZb33iuCLogPE=";
   };
 
   strictDeps = true;
