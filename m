From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-hyprland: 0-unstable-2026-09-07 -> 0-unstable-2026-11-24
Date: Tue, 24 Nov 2026 14:09:24 +0000
Message-ID: <592584.patch.57313282d7da@nixpkgs.nixlore.dev>
In-Reply-To: <592584@nixpkgs.nixlore.dev>
References: <592584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592584/commits/57313282d7da2f6ce4c4e09242101634b1d6f3c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-hyprland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ii/iio-hyprland/package.nix b/pkgs/by-name/ii/iio-hyprland/package.nix
index 1d9f1fc4a50c..38f87be7ba98 100644
--- a/pkgs/by-name/ii/iio-hyprland/package.nix
+++ b/pkgs/by-name/ii/iio-hyprland/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "iio-hyprland";
-  version = "0-unstable-2026-09-07";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "JeanSchoeller";
     repo = "iio-hyprland";
-    rev = "8f562190a057c0b2b18dc703041da1a4a447a2a6";
-    hash = "sha256-RrknSGqeQH5vGnOnhoj13/tQ1AD07oz+xGMcvAnPkvc=";
+    rev = "460a7b5aaa6db536e23bd2d8aa1dbae3b9f80566";
+    hash = "sha256-amV9FmlfdD4xHMekbt5AaE/FPkG0LNrdb+dzg6tUwSM=";
   };
 
   buildInputs = [ dbus ];
