From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmeet: 2.1.0 -> 2.1.1
Date: Mon, 30 Nov 2026 19:42:19 +0000
Message-ID: <595753.patch.1a0b289b60fd@nixpkgs.nixlore.dev>
In-Reply-To: <595753@nixpkgs.nixlore.dev>
References: <595753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595753/commits/1a0b289b60fd3dc86045292b0ca86dc55d5ddeaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmeet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmeet/package.nix b/pkgs/by-name/km/kmeet/package.nix
index 0947b88d94ea..d8072e091434 100644
--- a/pkgs/by-name/km/kmeet/package.nix
+++ b/pkgs/by-name/km/kmeet/package.nix
@@ -6,12 +6,12 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "kmeet";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchurl {
     url = "https://download.storage5.infomaniak.com/meet/kmeet-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
     name = "kmeet-${finalAttrs.version}.AppImage";
-    hash = "sha256-VkiDS6r+myAu4CfC9RV2HVdoxnOLTHC4xqKSgqyZy30=";
+    hash = "sha256-v7C46HLd1X1ba5wCFocmJJnHRKkCgiBRJOZKgd04k0M=";
   };
 
   extraInstallCommands = ''
