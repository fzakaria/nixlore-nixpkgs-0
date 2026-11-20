From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmeet: 2.0.2 -> 2.1.0
Date: Fri, 20 Nov 2026 01:14:21 +0000
Message-ID: <590693.patch.fa56eb542452@nixpkgs.nixlore.dev>
In-Reply-To: <590693@nixpkgs.nixlore.dev>
References: <590693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590693/commits/fa56eb542452f4e785c410345f033be7231fdc69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmeet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmeet/package.nix b/pkgs/by-name/km/kmeet/package.nix
index 47168dd5cc21..c93d3912a05a 100644
--- a/pkgs/by-name/km/kmeet/package.nix
+++ b/pkgs/by-name/km/kmeet/package.nix
@@ -6,12 +6,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "kmeet";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://download.storage5.infomaniak.com/meet/kmeet-desktop-${version}-linux-x86_64.AppImage";
     name = "kmeet-${version}.AppImage";
-    hash = "sha256-lHbdfaLqn1QG2cfZCu9i0B1PZ3dDWZNi82PstxX29MI=";
+    hash = "sha256-VkiDS6r+myAu4CfC9RV2HVdoxnOLTHC4xqKSgqyZy30=";
   };
 
   extraInstallCommands =
