From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] budgie-backgrounds: 3.0 -> 4.1
Date: Sat, 19 Sep 2026 10:53:57 +0000
Message-ID: <564889.patch.e60df650b7a8@nixpkgs.nixlore.dev>
In-Reply-To: <564889@nixpkgs.nixlore.dev>
References: <564889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564889/commits/e60df650b7a80c143e25fd1f472f69fdfe0f12fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-backgrounds/compare/v3.0...v4.1
---
 pkgs/by-name/bu/budgie-backgrounds/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-backgrounds/package.nix b/pkgs/by-name/bu/budgie-backgrounds/package.nix
index b4f7b502ace6..fc40c472d55e 100644
--- a/pkgs/by-name/bu/budgie-backgrounds/package.nix
+++ b/pkgs/by-name/bu/budgie-backgrounds/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   imagemagick,
-  jhead,
   meson,
   ninja,
   nix-update-script,
@@ -11,18 +10,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-backgrounds";
-  version = "3.0";
+  version = "4.1";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-backgrounds";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2E6+WDLIAwqiiPMJw+tLDCT3CnpboH4X0cB87zw/hBQ=";
+    hash = "sha256-veUGYYUIHfz8MTaVNWaOkWl2byWEQhTSp9iikSPcHsw=";
   };
 
   nativeBuildInputs = [
     imagemagick
-    jhead
     meson
     ninja
   ];
