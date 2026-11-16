From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stern: 1.34.0 -> 1.35.0
Date: Mon, 16 Nov 2026 04:18:10 +0000
Message-ID: <588886.patch.6992633f75e7@nixpkgs.nixlore.dev>
In-Reply-To: <588886@nixpkgs.nixlore.dev>
References: <588886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588886/commits/6992633f75e7af0858510b42dd873e0c765d4dcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stern/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stern/package.nix b/pkgs/by-name/st/stern/package.nix
index bee98af7fd2a..af4d50bfe5b0 100644
--- a/pkgs/by-name/st/stern/package.nix
+++ b/pkgs/by-name/st/stern/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stern";
-  version = "1.34.0";
+  version = "1.35.0";
 
   src = fetchFromGitHub {
     owner = "stern";
     repo = "stern";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zr3htHOxoE+9LE+nR1Lr9gEYL7M5qBpXFd0RIt9OaS4=";
+    hash = "sha256-E5LydpORm2uGFG6b7XWBzhWkGkDUdU20hoH+X5Xa9tE=";
   };
 
-  vendorHash = "sha256-CN0xMhGusZmA/MGKIjNH6orXcUttfZ+3vNbz2tAnuOo=";
+  vendorHash = "sha256-a76DtJOd8SDDToiulu5Ybw9/K7p/UcVaP2xe7P/MD6E=";
 
   subPackages = [ "." ];
 
