From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_ttf: 2.0.11-unstable-2024-04-23 -> 2.0.11-unstable-2026-07-05
Date: Mon, 06 Jul 2026 07:29:52 +0000
Message-ID: <538896.patch.5b35c4e0c9ef@nixpkgs.nixlore.dev>
In-Reply-To: <538896@nixpkgs.nixlore.dev>
References: <538896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538896/commits/5b35c4e0c9ef96459a0c6b8b331cc4dde05b4836
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_ttf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_ttf/package.nix b/pkgs/by-name/sd/SDL_ttf/package.nix
index 0bc0349ed809..7346ce264b91 100644
--- a/pkgs/by-name/sd/SDL_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL_ttf/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_ttf";
-  version = "2.0.11-unstable-2024-04-23";
+  version = "2.0.11-unstable-2026-07-05";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_ttf";
-    rev = "3c4233732b94ce08d5f6a868e597af39e13f8b23";
-    hash = "sha256-FX6Ko4CaOSCSKdpWVsJhTZXlWk1cnjbfVfMDiGG2+TU=";
+    rev = "3af6dd26174bb719c241447d1ea55e40597bb9a6";
+    hash = "sha256-OLPsLIddOnKpMjW+P9D1gEKyYC125X6sqpBbm44d8d8=";
   };
 
   buildInputs = [
