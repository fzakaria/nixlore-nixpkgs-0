From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage_2: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 02:27:49 +0000
Message-ID: <593400.patch.3686598f4d28@nixpkgs.nixlore.dev>
In-Reply-To: <593400@nixpkgs.nixlore.dev>
References: <593400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593400/commits/3686598f4d28034f5e7dcbc94247e99d2ab3a0a2
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v2.6.0

Not-cherry-picked-because: different package formatting
---
 pkgs/tools/filesystems/garage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index de6f2bc51364..fce15c5dac15 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -124,9 +124,9 @@ rec {
   };
 
   garage_2 = generic {
-    version = "2.5.0";
-    hash = "sha256-5jWgH+hi0Ouqszapw00KOBHFjxlV/y4T7IB22IRaEHE=";
-    cargoHash = "sha256-xk1lMNnGp4qWK7BvgdUKIvc+cR5HDw0GFfV6q64yMso=";
+    version = "2.6.0";
+    hash = "sha256-Tabc1LHCY5vAmRba5YsOPh+bKhU+Xn8Fc3LUdVgIuFE=";
+    cargoHash = "sha256-CHOpkA4JZX9ZxLScKW3XsGVp4zFBXHFXmUFcY07tRJg=";
   };
 
   garage = garage_1;
