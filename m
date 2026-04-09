From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] flat-remix-gtk: switch to tag + hash in fetchFromGitHub
Date: Thu, 09 Apr 2026 16:40:04 +0000
Message-ID: <508358.patch.c2e4361ae410@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/c2e4361ae41004c9279b437c83c59ac31bbd5900
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flat-remix-gtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flat-remix-gtk/package.nix b/pkgs/by-name/fl/flat-remix-gtk/package.nix
index e2764fe1a3f4..ce57e75fcb3d 100644
--- a/pkgs/by-name/fl/flat-remix-gtk/package.nix
+++ b/pkgs/by-name/fl/flat-remix-gtk/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "daniruiz";
     repo = "flat-remix-gtk";
-    rev = finalAttrs.version;
-    sha256 = "sha256-EWe84bLG14RkCNbHp0S5FbUQ5/Ye/KbCk3gPTsGg9oQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-EWe84bLG14RkCNbHp0S5FbUQ5/Ye/KbCk3gPTsGg9oQ=";
   };
 
   dontBuild = true;
