From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprpicker: 0.4.7 -> 0.4.8
Date: Tue, 03 Nov 2026 18:04:45 +0000
Message-ID: <582769.patch.f1ca31b4f593@nixpkgs.nixlore.dev>
In-Reply-To: <582769@nixpkgs.nixlore.dev>
References: <582769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582769/commits/f1ca31b4f5930dd1a31dc8e37f51882ed84f5aa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpicker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpicker/package.nix b/pkgs/by-name/hy/hyprpicker/package.nix
index 454b0fd38186..a6482c705449 100644
--- a/pkgs/by-name/hy/hyprpicker/package.nix
+++ b/pkgs/by-name/hy/hyprpicker/package.nix
@@ -20,13 +20,13 @@
 }:
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprpicker" + lib.optionalString debug "-debug";
-  version = "0.4.7";
+  version = "0.4.8";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprpicker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ABumeksE8Bvtdb6g4vJ2jA9BLlYHnXU86VAuKJhBPoY=";
+    hash = "sha256-oFZ7DUtYYVsrK2Wb5BG2Dg7cn/MfXAfdMNStHEML23Q=";
   };
 
   cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
