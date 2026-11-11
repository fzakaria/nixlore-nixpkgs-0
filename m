From: "jihoo" <134384139+jihoo12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] shady: use default Meson build type
Date: Wed, 11 Nov 2026 12:56:12 +0000
Message-ID: <586700.patch.9c9f22090686@nixpkgs.nixlore.dev>
In-Reply-To: <586700@nixpkgs.nixlore.dev>
References: <586700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700/commits/9c9f220906864d78656d008384a150b53ba98637
X-GitHub-Login: jihoo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shady/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sh/shady/package.nix b/pkgs/by-name/sh/shady/package.nix
index 8ea51ec1acd7..11ffcb27160e 100644
--- a/pkgs/by-name/sh/shady/package.nix
+++ b/pkgs/by-name/sh/shady/package.nix
@@ -58,8 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     fontconfig
   ];
-
-  mesonBuildType = "release";
   mesonFlags = [
     (lib.mesonBool "installed_data" true)
     # Provide a fallback cursor theme for systems without one installed.
