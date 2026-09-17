From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sone: 0.21.0 -> 0.22.1
Date: Thu, 17 Sep 2026 20:40:46 +0000
Message-ID: <564334.patch.8ad51bfa6bc5@nixpkgs.nixlore.dev>
In-Reply-To: <564334@nixpkgs.nixlore.dev>
References: <564334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564334/commits/8ad51bfa6bc5da8ff216ded7d38a698d792b3ab9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lullabyX/sone/releases/tag/v0.22.1
---
 pkgs/by-name/so/sone/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
index 91f5114aeac3..70bd75edc9bd 100644
--- a/pkgs/by-name/so/sone/package.nix
+++ b/pkgs/by-name/so/sone/package.nix
@@ -26,22 +26,22 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sone";
-  version = "0.21.0";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "lullabyX";
     repo = "sone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JhzO4n6bR9Mb5U8hr6DuRm2xCjTVPasA86d6d/EG5Ig=";
+    hash = "sha256-SIymtYbmu+aW5JRQR3HHfJk/I8feWVDOXJSeLDK93Hs=";
   };
 
-  cargoHash = "sha256-sLw31tCdmNLubsWySwGS5cp935wpqkwmM8/YCuQnM98=";
+  cargoHash = "sha256-Qeyg22j8JKFzzBxdvOeCFFn970DlANSOt9MAWlen4+I=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-JCvImjN73oImtPKstbqqBsKHDW9iLPJMQsNm5I4Ws7k=";
+    hash = "sha256-Yu1FBJv3jeHFBHX4StEe4UWGqPID7zTuvOpHjAye6hY=";
   };
 
   nativeBuildInputs = [
