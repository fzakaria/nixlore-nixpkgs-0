From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-hyprland: 0-unstable-2026-02-26 -> 0-unstable-2026-09-07
Date: Thu, 17 Sep 2026 11:39:23 +0000
Message-ID: <564185.patch.b8fa20b82edc@nixpkgs.nixlore.dev>
In-Reply-To: <564185@nixpkgs.nixlore.dev>
References: <564185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564185/commits/b8fa20b82edc03a85e4752e23fa0edfe89bc090d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-hyprland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ii/iio-hyprland/package.nix b/pkgs/by-name/ii/iio-hyprland/package.nix
index d6fa7010aa22..1d9f1fc4a50c 100644
--- a/pkgs/by-name/ii/iio-hyprland/package.nix
+++ b/pkgs/by-name/ii/iio-hyprland/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "iio-hyprland";
-  version = "0-unstable-2026-02-26";
+  version = "0-unstable-2026-09-07";
 
   src = fetchFromGitHub {
     owner = "JeanSchoeller";
     repo = "iio-hyprland";
-    rev = "1dec30019fbe8cd375b6050eb597a01328435d79";
-    hash = "sha256-YTbCWQVmpshvtY//e6kPQtbn/Msbjx9NN0j0LQFzfNE=";
+    rev = "8f562190a057c0b2b18dc703041da1a4a447a2a6";
+    hash = "sha256-RrknSGqeQH5vGnOnhoj13/tQ1AD07oz+xGMcvAnPkvc=";
   };
 
   buildInputs = [ dbus ];
