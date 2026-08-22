From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: 8.5.3 -> 8.5.9
Date: Sat, 22 Aug 2026 11:55:16 +0000
Message-ID: <555372.patch.7086ffcd24a0@nixpkgs.nixlore.dev>
In-Reply-To: <555372@nixpkgs.nixlore.dev>
References: <555372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555372/commits/7086ffcd24a09ed3a7b183369d0b0a04da3a2f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altair/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index a0b470ce9ea8..e7100f1fd4a4 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "altair";
-  version = "8.5.3";
+  version = "8.5.9";
 
   src = fetchurl {
     url = "https://github.com/altair-graphql/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
-    sha256 = "sha256-XPw4NCtkInCes471as0Vtvr/SMRaJS6MNBGg0oo/Dro=";
+    sha256 = "sha256-8S2ADsnPofUVO8vUGh2pFS7f52FB3O1CyeGIVw0SE6o=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
