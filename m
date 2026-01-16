From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wowup-cf: 2.20.0 -> 2.22.0
Date: Fri, 16 Jan 2026 04:51:54 +0000
Message-ID: <480596.patch.1bfdf475c71f@nixpkgs.nixlore.dev>
In-Reply-To: <480596@nixpkgs.nixlore.dev>
References: <480596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480596/commits/1bfdf475c71f6bcc7b1061aa728d99df9f13ff4d
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wowup-cf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index 8e9f2bdabce4..fb00c57ec04c 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.20.0";
+  version = "2.22.0";
   pname = "wowup-cf";
 
   src = fetchurl {
     url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
-    hash = "sha256-Fu0FqeWJip0cXSifu1QDktu73SsxGpkEU3cuYbFghxc=";
+    hash = "sha256-X5gDnj4YBZRBwJEeb8sVMNoGmWUI9iVdWOmsA20bWig=";
   };
 
   appimageContents = appimageTools.extractType1 { inherit pname version src; };
