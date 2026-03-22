From: "Masato" <tael43@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ardour: drop stale helper maintainers
Date: Sun, 22 Mar 2026 07:33:14 +0000
Message-ID: <502132.patch.a58b8b9bd658@nixpkgs.nixlore.dev>
In-Reply-To: <502132@nixpkgs.nixlore.dev>
References: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132/commits/a58b8b9bd658d311d02288b301b4bf0afab4800c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardour/aubio-darwin.nix           | 4 ----
 pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix | 1 -
 2 files changed, 5 deletions(-)

diff --git a/pkgs/by-name/ar/ardour/aubio-darwin.nix b/pkgs/by-name/ar/ardour/aubio-darwin.nix
index 751bdcb75e72..75784c62aa67 100644
--- a/pkgs/by-name/ar/ardour/aubio-darwin.nix
+++ b/pkgs/by-name/ar/ardour/aubio-darwin.nix
@@ -47,10 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for audio labelling";
     homepage = "https://aubio.org/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
-      marcweber
-      fpletz
-    ];
     platforms = [ "aarch64-darwin" ];
   };
 })
diff --git a/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix b/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
index 8415fd037771..cb23bec518a7 100644
--- a/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
+++ b/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
     description = "Audio processing plugin system for descriptive audio analysis plugins";
     homepage = "https://vamp-plugins.org/";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.marcweber ];
     platforms = [ "aarch64-darwin" ];
   };
 }
