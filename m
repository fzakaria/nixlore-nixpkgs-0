From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xf86-input-wacom: use tag/hash for fetcher
Date: Sat, 31 Jan 2026 10:13:41 +0000
Message-ID: <485588.patch.e00de075004f@nixpkgs.nixlore.dev>
In-Reply-To: <485588@nixpkgs.nixlore.dev>
References: <485588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485588/commits/e00de075004fc8ff06bcdcbbe49f6eb9c8b4713a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-input-wacom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index d0d57d1fdcc6..3fe647d34c52 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "linuxwacom";
     repo = "xf86-input-wacom";
-    rev = "xf86-input-wacom-${finalAttrs.version}";
-    sha256 = "sha256-12m9PL28NnqIwNpGHOFqjJaNrzBaagdG3Sp/jSLpgkE=";
+    tag = "xf86-input-wacom-${finalAttrs.version}";
+    hash = "sha256-12m9PL28NnqIwNpGHOFqjJaNrzBaagdG3Sp/jSLpgkE=";
   };
 
   preConfigure = ''
