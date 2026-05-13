From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepcb: 2.0.0 -> 2.0.1
Date: Wed, 13 May 2026 21:21:47 +0000
Message-ID: <519922.patch.c5cbd962256e@nixpkgs.nixlore.dev>
In-Reply-To: <519922@nixpkgs.nixlore.dev>
References: <519922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519922/commits/c5cbd962256e885e9b2aa551224420ed3b5c9b6a
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librepcb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librepcb/package.nix b/pkgs/by-name/li/librepcb/package.nix
index 7a371b701c5d..191c37c7d52d 100644
--- a/pkgs/by-name/li/librepcb/package.nix
+++ b/pkgs/by-name/li/librepcb/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "librepcb";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "librepcb";
     repo = "librepcb";
     rev = version;
-    hash = "sha256-8hMPrpqwGNYXUTJGL/CMSP+Sjv5F6ZTkJHqauuOxwTw=";
+    hash = "sha256-UliGKDJB/+Xud9/sf8vwboVDQuI/GWroAEWQsVr5tRw=";
     fetchSubmodules = true;
   };
 
