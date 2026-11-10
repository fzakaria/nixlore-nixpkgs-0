From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rom: 0.4.0 -> 0.5.0
Date: Tue, 10 Nov 2026 19:46:18 +0000
Message-ID: <586343.patch.efd7a96a01b9@nixpkgs.nixlore.dev>
In-Reply-To: <586343@nixpkgs.nixlore.dev>
References: <586343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586343/commits/efd7a96a01b989708173421b2a28d0037ec6b150
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I431f81229ce81ca64026bd197d4af0646a6a6964
---
 pkgs/by-name/ro/rom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
index a3d3d04f8842..56e57f7e4688 100644
--- a/pkgs/by-name/ro/rom/package.nix
+++ b/pkgs/by-name/ro/rom/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rom";
-  version = "0.4.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "manic-systems";
     repo = "rom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DDoke7/RqXX/1ccS3No2DnkXo8Im8eokrGZyCDayHlk=";
+    hash = "sha256-UQMxdZKSqb6EyYCIIre2xPnR+leWf8lmtiMT915PJbc=";
   };
 
-  cargoHash = "sha256-TQj4Mgcd948vPPsYrbOTgVpmyEHOxysa/a4a4m+WbIk=";
+  cargoHash = "sha256-eO568DgN0zfFpX+B/DjlFBfmIDRrkHlZgnRn30ka7T8=";
 
   passthru.updateScript = nix-update-script { };
 
