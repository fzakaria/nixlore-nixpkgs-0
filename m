From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr: 4.9.0 -> 4.10.0
Date: Fri, 20 Nov 2026 11:29:11 +0000
Message-ID: <590823.patch.66f14acf7309@nixpkgs.nixlore.dev>
In-Reply-To: <590823@nixpkgs.nixlore.dev>
References: <590823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590823/commits/66f14acf7309a784c2a90fac4f9518331a999fee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index 7f2a3bfd3240..a3eb286781e8 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -9,11 +9,11 @@
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
 let
   pname = "zettlr";
-  version = "4.9.0";
+  version = "4.10.0";
 
   src = fetchurl {
     url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
-    hash = "sha256-2WOabu+DR18pl3FsFc7tXx1H98ynMkZbUs885QfAaHM=";
+    hash = "sha256-v290WMI3eBjV1O0AinIcKVvsLCXVcM+PVNBT+IGVCPw=";
   };
   appimageContents = appimageTools.extract {
     inherit pname version src;
