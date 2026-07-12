From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplenote: 2.27.1 -> 2.27.2-md-editor-wysiwyg.1
Date: Sun, 12 Jul 2026 00:37:41 +0000
Message-ID: <540912.patch.f7e7637d9daa@nixpkgs.nixlore.dev>
In-Reply-To: <540912@nixpkgs.nixlore.dev>
References: <540912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540912/commits/f7e7637d9daaefe0e4b01710f39c83abc2b843a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplenote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index 3818dfb1e247..04e4018192e1 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -8,11 +8,11 @@
 
 let
   pname = "simplenote";
-  version = "2.27.1";
+  version = "2.27.2-md-editor-wysiwyg.1";
 
   src = fetchurl {
     url = "https://github.com/Automattic/simplenote-electron/releases/download/v${version}/Simplenote-linux-${version}-x86_64.AppImage";
-    hash = "sha512-jf9mnmf+5Xcowxgx7uizWVmv88gPdYwojQ2f+xhbqnXaHD3dSbcW2YdxiV3qjmFsRzUgwZvBVOGpOMvnSHuQDA==";
+    hash = "sha256-l8xqWev77dcME9S+5H2Tr7K31pR9WqoIzbMhTMXkkM0=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
