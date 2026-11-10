From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.13 -> 3.3.16
Date: Tue, 10 Nov 2026 18:27:55 +0000
Message-ID: <586317.patch.d6f59d028a4d@nixpkgs.nixlore.dev>
In-Reply-To: <586317@nixpkgs.nixlore.dev>
References: <586317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586317/commits/d6f59d028a4d2f7497174e4ab0b8acc08ecef0fb
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index aefdfe48f6ea..17b3c8a02744 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.13";
+  version = "3.3.16";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SD372cs9nC/BsnBXMGsMcq3/HlbBCHLgSKR6WUBmaoI=";
+    hash = "sha256-NOh3STAXUiHlCeBmKul4SSDv3AfOxuG3UH5nQ2wGzZ8=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 4;
-    hash = "sha256-gBPZiTY7ulsjhs9y2KZLn5IMKB9Zc5IEs8q5hH2BQQg=";
+    hash = "sha256-BmKR2Hvs+87PuGkN335186qo5d3Nx+Q696IWBd6istU=";
   };
 
   nativeBuildInputs = [
