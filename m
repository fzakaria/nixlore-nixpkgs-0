From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-privacy-indicator: 0.1.2 -> 0.3.1
Date: Wed, 11 Nov 2026 19:01:26 +0000
Message-ID: <586864.patch.4fc0ed46b9b5@nixpkgs.nixlore.dev>
In-Reply-To: <586864@nixpkgs.nixlore.dev>
References: <586864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586864/commits/4fc0ed46b9b5e781d4c6ca9c9483a9be0038476d
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                                    | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-privacy-indicator/package.nix b/pkgs/by-name/co/cosmic-ext-applet-privacy-indicator/package.nix
index a5bc76d1a065..c5bbd667452a 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-privacy-indicator/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-privacy-indicator/package.nix
@@ -11,24 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-applet-privacy-indicator";
-  version = "0.1.2";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "D-Brox";
     repo = "cosmic-ext-applet-privacy-indicator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LfvnVkyXRl58YAXi98B/c0DXve+tT4picRlT6+t4Hqw=";
+    hash = "sha256-W7ZS/wS3il0kM6dys/PsxwxVRiyMea9jEup0ogIb9DQ=";
   };
 
-  cargoHash = "sha256-Tbcjnbjyo+FoYtRe5KnPiEzV+1PkzHOnbVDRe/pJul0=";
-
-  cargoPatches = [
-    (fetchpatch {
-      name = "deduplicate-sctk.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/D-Brox/cosmic-ext-applet-privacy-indicator/pull/7.diff?full_index=1";
-      hash = "sha256-BN32JHouyIqJzBR6Mlp2pw/JhU5c6hdtG+P2SEl/0pA=";
-    })
-  ];
+  cargoHash = "sha256-llRReOfYZG4nFNci7XoyR4YXj37CHsXEX4ejy6orbUs=";
 
   nativeBuildInputs = [
     just
