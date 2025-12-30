From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellarium: 25.3 -> 25.4
Date: Tue, 30 Dec 2025 09:31:34 +0000
Message-ID: <475260.patch.e95eb3724882@nixpkgs.nixlore.dev>
In-Reply-To: <475260@nixpkgs.nixlore.dev>
References: <475260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475260/commits/e95eb3724882591cfb5666b7786ccd3b47a12f57
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stellarium/stellarium/releases/tag/v25.4
---
 pkgs/by-name/st/stellarium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stellarium/package.nix b/pkgs/by-name/st/stellarium/package.nix
index 0e693f0bbcfb..9ba7325f883b 100644
--- a/pkgs/by-name/st/stellarium/package.nix
+++ b/pkgs/by-name/st/stellarium/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellarium";
-  version = "25.3";
+  version = "25.4";
 
   src = fetchFromGitHub {
     owner = "Stellarium";
     repo = "stellarium";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9uQ6u1+dSszmKG8eY6kSXhqsCPRGw6tulCTCrLByIxc=";
+    hash = "sha256-DA4VuVTVGTTzZA9ml+sh6R2qUU+QhHD9k1qOb8C5sSA=";
   };
 
   patches = [
