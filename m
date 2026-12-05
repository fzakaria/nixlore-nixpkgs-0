From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-mahjongg: 51.0 -> 51.1
Date: Sat, 05 Dec 2026 13:38:45 +0000
Message-ID: <597933.patch.9fa1e5b3b278@nixpkgs.nixlore.dev>
In-Reply-To: <597933@nixpkgs.nixlore.dev>
References: <597933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597933/commits/9fa1e5b3b27803efffdac4ac4ed4584734e7a6a5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/raw/51.1/NEWS

diff: https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/compare/51.0...51.1
---
 pkgs/by-name/gn/gnome-mahjongg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
index 3588fd551e81..657ddf06e938 100644
--- a/pkgs/by-name/gn/gnome-mahjongg/package.nix
+++ b/pkgs/by-name/gn/gnome-mahjongg/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-mahjongg";
-  version = "51.0";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.major finalAttrs.version}/gnome-mahjongg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-g4moJK97Xq6S1snGLqn94VJ/iAwQ/lEkbTi+7DG4wog=";
+    hash = "sha256-LvmhzSRtjMyczSf6Q1+XKoHe+c8+zMTIgMu4kp/7iCE=";
   };
 
   nativeBuildInputs = [
