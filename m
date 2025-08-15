From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xfce.libxfce4ui: 4.20.1 -> 4.20.2
Date: Fri, 15 Aug 2025 15:50:00 +0000
Message-ID: <434007.patch.b99f526798eb@nixpkgs.nixlore.dev>
In-Reply-To: <434007@nixpkgs.nixlore.dev>
References: <434007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434007/commits/b99f526798ebac55201471fba3491e2d39f217ad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/libxfce4ui/-/compare/libxfce4ui-4.20.1...libxfce4ui-4.20.2
---
 pkgs/desktops/xfce/core/libxfce4ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4ui/default.nix b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
index 66ce6baf9687..31a4272dc211 100644
--- a/pkgs/desktops/xfce/core/libxfce4ui/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
@@ -23,9 +23,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "libxfce4ui";
-  version = "4.20.1";
+  version = "4.20.2";
 
-  sha256 = "sha256-CY9KCCbKBAuoYAJtPHlQj04dUuCZAovnyJsBgjzzQkI=";
+  sha256 = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
 
   nativeBuildInputs = [
     perl
