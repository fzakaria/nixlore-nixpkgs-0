From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyprpwcenter: 0.1.0 -> 0.1.1
Date: Tue, 18 Nov 2025 17:24:48 +0000
Message-ID: <462946.patch.b41124967a7f@nixpkgs.nixlore.dev>
In-Reply-To: <462946@nixpkgs.nixlore.dev>
References: <462946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462946/commits/b41124967a7f993ccb8c07e3c6e10358db5925b5
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpwcenter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpwcenter/package.nix b/pkgs/by-name/hy/hyprpwcenter/package.nix
index 095cf994f61b..e39d07d5db04 100644
--- a/pkgs/by-name/hy/hyprpwcenter/package.nix
+++ b/pkgs/by-name/hy/hyprpwcenter/package.nix
@@ -16,13 +16,13 @@
 
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprpwcenter";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprpwcenter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kE3VlkJjpFxjbgdKCFumg/Oxn4n7Z//5atAObpPiRY=";
+    hash = "sha256-Hxv5Xjlnv70Q/MGLZ4eTlhW8jYhx4gzhn3YL4oc4hN0=";
   };
 
   nativeBuildInputs = [
