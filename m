From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-generic: 1.0.0 -> 1.2.0
Date: Sun, 08 Nov 2026 06:27:37 +0000
Message-ID: <584842.patch.102cf8c26d43@nixpkgs.nixlore.dev>
In-Reply-To: <584842@nixpkgs.nixlore.dev>
References: <584842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584842/commits/102cf8c26d4381f652036dec3403734593778143
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
index ea909e3c60a8..9dfd60057fca 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-generic";
-  version = "1.0.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "lamco-admin";
     repo = "xdg-desktop-portal-generic";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YuwIaPA2E1QtSVz4mwteDEaZEBwaUoYLdfArGsJqHn0=";
+    hash = "sha256-3TXe8UjXhI9JXAFYTBkSqBC79elMVFtjBpcBCvUGQJQ=";
   };
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
   '';
 
-  cargoHash = "sha256-EVmHmeoh1THLRrqn3v1WjvHNxBFopdCz3n5C4eOBrNg=";
+  cargoHash = "sha256-dSuMZONCmH/b5TcqpXqGgf6XriXL4Yy3+vPupdwhcMw=";
 
   nativeBuildInputs = [
     pkg-config
