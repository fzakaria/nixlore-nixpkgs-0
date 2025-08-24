From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-hyprland: 0-unstable-2025-06-11 -> 0-unstable-2025-08-21
Date: Sun, 24 Aug 2025 13:47:13 +0000
Message-ID: <436477.patch.dbc4f676ddcc@nixpkgs.nixlore.dev>
In-Reply-To: <436477@nixpkgs.nixlore.dev>
References: <436477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436477/commits/dbc4f676ddccd7daf1817ae41012a2a3b255a490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-hyprland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ii/iio-hyprland/package.nix b/pkgs/by-name/ii/iio-hyprland/package.nix
index 71a4370f70fc..137dff309b13 100644
--- a/pkgs/by-name/ii/iio-hyprland/package.nix
+++ b/pkgs/by-name/ii/iio-hyprland/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "iio-hyprland";
-  version = "0-unstable-2025-06-11";
+  version = "0-unstable-2025-08-21";
 
   src = fetchFromGitHub {
     owner = "JeanSchoeller";
     repo = "iio-hyprland";
-    rev = "f7ae269294bc812e966b9b60b89beefcdfd68821";
-    hash = "sha256-tWMjZ5DktOIvgl45RRgaOF0x5Kj5gsKZG79LGNLyw58=";
+    rev = "282f38c700ebf0b69df5aae40134d56e4cd67775";
+    hash = "sha256-mzp2KV9SAsZL/exXSZHFPArcTV8uh3LXufADKX4ppEU=";
   };
 
   buildInputs = [ dbus ];
