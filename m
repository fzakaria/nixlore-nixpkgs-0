From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilinos: 16.1.0 -> 17.3.0
Date: Fri, 23 Jan 2026 14:47:36 +0000
Message-ID: <483094.patch.50c268e02507@nixpkgs.nixlore.dev>
In-Reply-To: <483094@nixpkgs.nixlore.dev>
References: <483094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483094/commits/50c268e025076e80aa378e61794c17402f104806
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilinos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trilinos/package.nix b/pkgs/by-name/tr/trilinos/package.nix
index 6f9be0d259e0..70f3467164bb 100644
--- a/pkgs/by-name/tr/trilinos/package.nix
+++ b/pkgs/by-name/tr/trilinos/package.nix
@@ -60,13 +60,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "trilinos";
-  version = "16.1.0";
+  version = "17.3.0";
 
   src = fetchFromGitHub {
     owner = "trilinos";
     repo = "Trilinos";
     tag = "trilinos-release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-9Yn79kt7JHS30lc+qImSbLOU3Cdb87S3xmlm3v9G1uo=";
+    hash = "sha256-MwbJ/tQxgmKW7CTdCZkZjkeAbD3EfhVaZy7MuKNYhQI=";
   };
 
   nativeBuildInputs = [
