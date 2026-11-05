From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] fsrx: 1.0.3 -> 1.1.2
Date: Thu, 05 Nov 2026 08:12:57 +0000
Message-ID: <583510.patch.0cb411d5dce9@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/0cb411d5dce92abdf9ad3ab0d7b804e6b6f2cf57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsrx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsrx/package.nix b/pkgs/by-name/fs/fsrx/package.nix
index e752757531eb..d97dd50f75d9 100644
--- a/pkgs/by-name/fs/fsrx/package.nix
+++ b/pkgs/by-name/fs/fsrx/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fsrx";
-  version = "1.0.3";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "jrnxf";
     repo = "fsrx";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-4tepUeNAMeIArxXt5BEJbOivwXA5B53QheWP93yxW0A=";
+    sha256 = "sha256-iiVY1p0Yn9+JHUoUvPVKJmh+6JhSUvbcvWlRYWNRsCU=";
   };
 
-  cargoHash = "sha256-AnpMpfPLeL3ztSkfPqYvERyh4D397gcvlk45A+fE0aU=";
+  cargoHash = "sha256-Fr/HIaHmmKW9y+NAsGM+VHcnfoLi6t4GZblmW5OunOY=";
 
   passthru = {
     tests.version = testers.testVersion {
