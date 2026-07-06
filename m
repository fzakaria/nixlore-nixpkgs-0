From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyalog: 20.0.52753 -> 20.0.53963
Date: Mon, 06 Jul 2026 16:21:42 +0000
Message-ID: <539005.patch.e17f03e600d6@nixpkgs.nixlore.dev>
In-Reply-To: <539005@nixpkgs.nixlore.dev>
References: <539005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539005/commits/e17f03e600d680cafbd67048c1c487f187a62b94
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dyalog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index b972d23e5365..a926c8fba703 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -59,7 +59,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dyalog";
-  version = "20.0.52753";
+  version = "20.0.53963";
   shortVersion = lib.versions.majorMinor finalAttrs.version;
 
   passthru.sources =
@@ -79,12 +79,12 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux" = fetchArtifact {
         prefix = "linux_64";
         suffix = "unicode.x86_64.deb";
-        hash = "sha256-g5bilV2y7luWRZ1RPxe74F2mAKVHpKcytWWrX8dCuF8=";
+        hash = "sha256-4LjB/aHK40HecgZA7YUIoY/CaCnSoMOs9OoIhong8j4=";
       };
       "aarch64-linux" = fetchArtifact {
         prefix = "linux_64";
         suffix = "unicode.aarch64.deb";
-        hash = "sha256-DR7Kjqdp5BKW3XKUNYIdaUiR4Wd+sWkiSLtT5Ni1E4E=";
+        hash = "sha256-5uVxMK0yowLOARW+PjFDpFiUNc/0cU/5lzY8t5Z6DxY=";
       };
     };
 
