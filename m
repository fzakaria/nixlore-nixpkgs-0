From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tutanota-desktop: add awwpotato as maintainer
Date: Sun, 24 Aug 2025 18:37:23 +0000
Message-ID: <436544.patch.7197c3479696@nixpkgs.nixlore.dev>
In-Reply-To: <436544@nixpkgs.nixlore.dev>
References: <436544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436544/commits/7197c3479696bcfe845b3a35d616b9aa8f09be10
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7cc6431ebbe249b32d123b3a827c01c602c5743)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 2ffea6e5a7e7..b8a4041f7867 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -46,7 +46,7 @@ appimageTools.wrapType2 rec {
     changelog = "https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-${version}";
     license = licenses.gpl3Only;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.awwpotato ];
     mainProgram = "tutanota-desktop";
     platforms = [ "x86_64-linux" ];
   };
