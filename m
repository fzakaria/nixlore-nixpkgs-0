From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labymod-launcher: 3.0.13 -> 3.0.14
Date: Wed, 26 Aug 2026 00:51:35 +0000
Message-ID: <556587.patch.32c5dd52deaf@nixpkgs.nixlore.dev>
In-Reply-To: <556587@nixpkgs.nixlore.dev>
References: <556587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556587/commits/32c5dd52deaf561f65682129b74a3e1d55892c78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labymod-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index 9061a1af8dc1..c7932b4f03fe 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -6,12 +6,12 @@
 
 let
   pname = "labymod-launcher";
-  version = "3.0.13";
+  version = "3.0.14";
 
   src = fetchurl {
     name = "labymod-launcher";
     url = "https://releases.r2.labymod.net/launcher/linux/x64/LabyMod%20Launcher-${version}.AppImage";
-    hash = "sha256-9faOKYfWUUe7MboGQYwsU1eRNQkMX/1Cy0U3ALtlZjo=";
+    hash = "sha256-+NEO4Z8/g54o11YtCFzvNTWHcOTDZyBAQvEcpNg9/Nw=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
