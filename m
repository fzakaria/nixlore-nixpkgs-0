From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.lomiri-mediaplayer-app: 1.1.1 -> 1.1.2
Date: Sat, 29 Aug 2026 01:29:36 +0000
Message-ID: <557573.patch.7aa4a6c7cbd3@nixpkgs.nixlore.dev>
In-Reply-To: <557573@nixpkgs.nixlore.dev>
References: <557573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557573/commits/7aa4a6c7cbd35783f682044e01beaa5bb03e42aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/applications/lomiri-mediaplayer-app/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
index 98a44515affe..0697c3335096 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-mediaplayer-app";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-mediaplayer-app";
     tag = finalAttrs.version;
-    hash = "sha256-A1tAXQXDwVZ3ILFcJKCtbOm1iNxPFOXQIS6p7fPbqwM=";
+    hash = "sha256-1RamS4cOIxi1vGy0tldMYtgbtJ86r2K54DTOJqKMLuE=";
   };
 
   postPatch = ''
