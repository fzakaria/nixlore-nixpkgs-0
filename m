From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-generic: 1.2.0 -> 1.3.0
Date: Fri, 20 Nov 2026 12:21:12 +0000
Message-ID: <590839.patch.ff475d601ecf@nixpkgs.nixlore.dev>
In-Reply-To: <590839@nixpkgs.nixlore.dev>
References: <590839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590839/commits/ff475d601ecf69efcfea7b1f766b6ef4421c8470
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
index 9dfd60057fca..4946a13650f9 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-generic";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "lamco-admin";
     repo = "xdg-desktop-portal-generic";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3TXe8UjXhI9JXAFYTBkSqBC79elMVFtjBpcBCvUGQJQ=";
+    hash = "sha256-wuhsqcc/ehVQ9EYEAlRSqMFpEvyBgw+kjypkIOIkt7o=";
   };
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
   '';
 
-  cargoHash = "sha256-dSuMZONCmH/b5TcqpXqGgf6XriXL4Yy3+vPupdwhcMw=";
+  cargoHash = "sha256-XqrdzcGqS1DpAg27EqCsc5GdQ22Y9iOc7bYkDYZh+B0=";
 
   nativeBuildInputs = [
     pkg-config
