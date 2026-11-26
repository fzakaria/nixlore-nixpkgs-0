From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoprefixer: 10.6.2 -> 10.7.0
Date: Thu, 26 Nov 2026 23:41:19 +0000
Message-ID: <593904.patch.24bf783cec31@nixpkgs.nixlore.dev>
In-Reply-To: <593904@nixpkgs.nixlore.dev>
References: <593904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593904/commits/24bf783cec31e0f4ebff436e09c41cd6917ea083
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoprefixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
index 0c7abca58311..41d1ba8f3677 100644
--- a/pkgs/by-name/au/autoprefixer/package.nix
+++ b/pkgs/by-name/au/autoprefixer/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "autoprefixer";
-  version = "10.6.2";
+  version = "10.7.0";
 
   src = fetchFromGitHub {
     owner = "postcss";
     repo = "autoprefixer";
     tag = finalAttrs.version;
-    hash = "sha256-yvIQqirAli3rEMr8z3UA3mvRB2e6QKsGP2LI8opPSeM=";
+    hash = "sha256-ZVgNKrZryKAJPVLx/oRO9EGIe/2lRM/94y/j9tzSEW0=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-wFy3YsQk1JAlXW53J1rseQ7UpxyoKStANbb+Eqioo/0=";
+    hash = "sha256-FKeUTciCLKWiWUcL8tvpOBr8JDkLNUExh4ByPkNcPmo=";
   };
 
   installPhase = ''
