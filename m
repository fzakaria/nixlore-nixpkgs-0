From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] blender: update meta.description
Date: Thu, 05 Nov 2026 03:48:45 +0000
Message-ID: <583448.patch.66d9c45112ea@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/66d9c45112ea4d6017be096f0451f512d68901c6
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To more closely match the current opener of upstream README:

> Blender is the free and open source 3D creation suite. It supports the
> entirety of the 3D pipeline—modeling, rigging, animation, simulation,
> rendering, compositing, motion tracking and video editing.
---
 pkgs/by-name/bl/blender/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 18011aa1771b..c39072eefd42 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -556,7 +556,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "3D Creation/Animation/Publishing System";
+    description = "Free and open source 3D creation suite";
     homepage = "https://www.blender.org";
     license = with lib.licenses; [ gpl2Plus ];
     donationPage = "https://fund.blender.org/";
