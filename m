From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-downloader: 0.13.0 -> 0.13.1
Date: Sun, 06 Dec 2026 16:50:50 +0000
Message-ID: <598368.patch.eb8fc5ebe3a1@nixpkgs.nixlore.dev>
In-Reply-To: <598368@nixpkgs.nixlore.dev>
References: <598368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598368/commits/eb8fc5ebe3a19aef34f8fc8a7a28f469fd28ffdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-downloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
index 54d57e6a933a..30accc4f0723 100644
--- a/pkgs/by-name/su/surge-downloader/package.nix
+++ b/pkgs/by-name/su/surge-downloader/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "surge-downloader";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "SurgeDM";
     repo = "Surge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CoAkTKhnQXiq4x4xYajgx3dTw9/dxOzwBgRMXlOBv54=";
+    hash = "sha256-L1df3p7Yfqa0yqOXEY2i8Ly/86TccfppkRpw4IwkZKc=";
   };
 
-  vendorHash = "sha256-STf2NB5HkWBmTwJSotuWgvQY3zS8vAE0qRRjO/haTsg=";
+  vendorHash = "sha256-erB1eTWkTCbWiMBn6yAeEiLMqaeKyJKfw49sa932y8U=";
 
   subPackages = [ "." ];
 
