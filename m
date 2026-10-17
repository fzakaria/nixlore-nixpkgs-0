From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musializer: alpha2 -> appimage-test
Date: Sat, 17 Oct 2026 12:59:55 +0000
Message-ID: <575245.patch.f442c56710c8@nixpkgs.nixlore.dev>
In-Reply-To: <575245@nixpkgs.nixlore.dev>
References: <575245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575245/commits/f442c56710c8057d86bfab2df98b2c7fd05b0897
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musializer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/musializer/package.nix b/pkgs/by-name/mu/musializer/package.nix
index ef7cfc57b2bf..928a3f95c039 100644
--- a/pkgs/by-name/mu/musializer/package.nix
+++ b/pkgs/by-name/mu/musializer/package.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "musializer";
-  version = "alpha2";
+  version = "appimage-test";
 
   src = fetchFromGitHub {
     owner = "tsoding";
     repo = "musializer";
     tag = finalAttrs.version;
-    hash = "sha256-EKmdv1gVrsajyjFnV6hngGnct4NAZ5SwtPHA43VZDlI=";
+    hash = "sha256-jeLZ0Wm0scKPLVE5ocPVqFTvndHChsSajGqPUorGfWI=";
   };
 
   postPatch = ''
