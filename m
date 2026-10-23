From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protonup-qt: 2.15.1 -> 2.16.0
Date: Fri, 23 Oct 2026 11:24:21 +0000
Message-ID: <577771.patch.99ab0bdecac7@nixpkgs.nixlore.dev>
In-Reply-To: <577771@nixpkgs.nixlore.dev>
References: <577771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577771/commits/99ab0bdecac7597aec00ad381c56b3ea1f308396
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonup-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protonup-qt/package.nix b/pkgs/by-name/pr/protonup-qt/package.nix
index ebed1818e564..22139f17a65d 100644
--- a/pkgs/by-name/pr/protonup-qt/package.nix
+++ b/pkgs/by-name/pr/protonup-qt/package.nix
@@ -7,11 +7,11 @@
 }:
 let
   pname = "protonup-qt";
-  version = "2.15.1";
+  version = "2.16.0";
 
   src = fetchurl {
     url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
-    hash = "sha256-/Xjvsf+gkHpSV4RGJJS5tCk4+f18AZ8+rqO4+vg36ME=";
+    hash = "sha256-hipxdQLwuWAfI+hJpLTf49aa7X58omLPG9xKVT+N5+w=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
