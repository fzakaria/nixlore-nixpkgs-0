From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starc: 0.7.7 -> 0.7.8
Date: Tue, 15 Jul 2025 09:45:27 +0000
Message-ID: <425371.patch.d46b8ed01b13@nixpkgs.nixlore.dev>
In-Reply-To: <425371@nixpkgs.nixlore.dev>
References: <425371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425371/commits/d46b8ed01b138de3fcded562436ffd5dd4ab1fd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starc/package.nix b/pkgs/by-name/st/starc/package.nix
index 0c1cb0e656b1..c5a10da2f9e9 100644
--- a/pkgs/by-name/st/starc/package.nix
+++ b/pkgs/by-name/st/starc/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "starc";
-  version = "0.7.7";
+  version = "0.7.8";
   src = fetchurl {
     url = "https://github.com/story-apps/starc/releases/download/v${version}/starc-setup.AppImage";
-    hash = "sha256-jjas5vx+emdc4OUjXFAGYkKrR6cgb9BlabVv17KAaIQ=";
+    hash = "sha256-thW7BzbY0eR72sa0eQT8iTo+K193k2C5b+R0zyXni9Y=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
