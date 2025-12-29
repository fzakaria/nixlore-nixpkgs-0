From: "hideyosh1" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.impatience: 0.5.2 -> 0.5.3
Date: Mon, 29 Dec 2025 23:31:33 +0000
Message-ID: <475175.patch.6dc4dc04eafb@nixpkgs.nixlore.dev>
In-Reply-To: <475175@nixpkgs.nixlore.dev>
References: <475175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475175/commits/6dc4dc04eafb523384e54e3d7821f28799b414a5
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds gnome 49 support
---
 pkgs/desktops/gnome/extensions/impatience/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/impatience/default.nix b/pkgs/desktops/gnome/extensions/impatience/default.nix
index e95c1526de07..3b30fc61dccd 100644
--- a/pkgs/desktops/gnome/extensions/impatience/default.nix
+++ b/pkgs/desktops/gnome/extensions/impatience/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "gnome-shell-extension-impatience";
-  version = "0.5.2-unstable-2025-02-24";
+  version = "0.5.3-unstable-2025-10-06";
 
   src = fetchFromGitHub {
     owner = "timbertson";
     repo = "gnome-shell-impatience";
-    rev = "527295a35b352596fed1fc07799f1e0792a77040"; # shows gnome 48 support
-    hash = "sha256-9xfZcKJpBttSP2IbGtjo4UxFEnADgQjyV3vx0jSg8nI=";
+    rev = "593f9cd52ffd7875265e7cfa2d03e0309fec55b1"; # shows gnome 49 support
+    hash = "sha256-Slcd47DX1Gdl5H1kkrn19s95eDpftyS2Wn25UpYCjYQ=";
   };
 
   buildInputs = [
