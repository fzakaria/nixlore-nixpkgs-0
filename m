From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syshud: 0-unstable-2026-05-11 -> 0-unstable-2026-05-26
Date: Tue, 26 May 2026 19:15:12 +0000
Message-ID: <524551.patch.1eadd76b1620@nixpkgs.nixlore.dev>
In-Reply-To: <524551@nixpkgs.nixlore.dev>
References: <524551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524551/commits/1eadd76b16204208bf54a027564c37f045d51cce
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syshud/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/syshud/package.nix b/pkgs/by-name/sy/syshud/package.nix
index 352610b078dc..5c99b3b1d6e9 100644
--- a/pkgs/by-name/sy/syshud/package.nix
+++ b/pkgs/by-name/sy/syshud/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "syshud";
-  version = "0-unstable-2026-05-11";
+  version = "0-unstable-2026-05-26";
 
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syshud";
-    rev = "5781eb0feb081a5fe8f1f364c4f29b9b403f89d4";
-    hash = "sha256-fpJmxz4+Gk1x4KWT5Fc/g3ypu6i0LZEqBrMpJ8GIgKs=";
+    rev = "4b5957bc95172268ba390e435be8916c4d1e7238";
+    hash = "sha256-j2fCi1dgb9w2Hu9pVXUemcIyuX+Rn5wYEfID6qYEPm4=";
   };
 
   postPatch = ''
@@ -78,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/System64fumo/syshud";
     license = lib.licenses.wtfpl;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ colinsane ];
+    maintainers = with lib.maintainers; [
+      colinsane
+      yarn
+    ];
   };
 })
