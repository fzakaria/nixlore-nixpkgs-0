From: "maj0e" <57637846+maj0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zettlr: 3.4.4 -> 4.1.0
Date: Tue, 20 Jan 2026 22:35:58 +0000
Message-ID: <482097.patch.5cf2004eb64c@nixpkgs.nixlore.dev>
In-Reply-To: <482097@nixpkgs.nixlore.dev>
References: <482097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482097/commits/5cf2004eb64ce1f783f27d10275e0d06e9c6492c
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index 3c7176f7d144..f4e10ba73eed 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -8,11 +8,11 @@
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
 let
   pname = "zettlr";
-  version = "3.4.4";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
-    hash = "sha256-ApgmHl9WoAmWl03tqv01D0W8orja25f7KZUFLhlZloQ=";
+    hash = "sha256-/6x2HhwW0+A7/CYC+HUCsJ2u1tp4zno6XjpvBLogUKU=";
   };
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
