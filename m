From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: 1.4.7 -> 1.4.8
Date: Thu, 03 Dec 2026 20:53:38 +0000
Message-ID: <597206.patch.bf42556a6202@nixpkgs.nixlore.dev>
In-Reply-To: <597206@nixpkgs.nixlore.dev>
References: <597206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597206/commits/bf42556a6202abea4c3281f4e0c7e882dbbb99af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clementine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index fef29e4d909a..3fe4f6ad4d62 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clementine";
-  version = "1.4.7";
+  version = "1.4.8";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
     tag = finalAttrs.version;
-    hash = "sha256-TanOSCpc18MY8zNuj2XFv+r8X+DOKjExqgeZZA0la8I=";
+    hash = "sha256-rzF7NT1ymwbm47QO9UcmENz97zvUKRWVFeGlbDDmA44=";
   };
 
   __structuredAttrs = true;
