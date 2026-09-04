From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _2bwm: 0.3 -> 0.4
Date: Fri, 04 Sep 2026 00:42:08 +0000
Message-ID: <559710.patch.0803bcdfa277@nixpkgs.nixlore.dev>
In-Reply-To: <559710@nixpkgs.nixlore.dev>
References: <559710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559710/commits/0803bcdfa2777893878e9f1da6e66e0ecc8359c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/2bwm/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
index cedbe5710a8c..306bc8cefa84 100644
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ b/pkgs/applications/window-managers/2bwm/default.nix
@@ -12,21 +12,19 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.3";
+  version = "0.4";
   pname = "2bwm";
 
   src = fetchFromGitHub {
     owner = "venam";
     repo = "2bwm";
     rev = "v${version}";
-    sha256 = "1xwib612ahv4rg9yl5injck89dlpyp5475xqgag0ydfd0r4sfld7";
+    sha256 = "sha256-yuW05cgW3m4yNXMvvOvVip6Z3jrrivcp+GC6KqjlF44=";
   };
 
   # Allow users set their own list of patches
   inherit patches;
 
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
   buildInputs = [
     libxcb
     libxcb-keysyms
