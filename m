From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: 2.8.0 -> 2.9.1
Date: Thu, 03 Dec 2026 23:00:05 +0000
Message-ID: <597246.patch.b8c668e6a335@nixpkgs.nixlore.dev>
In-Reply-To: <597246@nixpkgs.nixlore.dev>
References: <597246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597246/commits/b8c668e6a335b7dcc71a3fc2c63413849c9e9df8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 295f320084a5..b743f79b7e8d 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "2.8.0";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kKCAOpOrEGJULjRyzLtko7uReujJPwsVtSB+s14DVRU=";
+    hash = "sha256-X2paP7G3QWNjm7Sml1k1LAmgPUkt+D5X9vx8Mg5Krt0=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-FPiP4XrcUadVhDQYCsH683VWSzj6+uwKUIAKt6iB0hw=";
+    hash = "sha256-IyfEPq5fDFTu8Fmg1nL6+Ap1I/ugiyxNGYNxgVdu9DQ=";
   };
 
   nativeBuildInputs = [
