From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2025-08-11 -> 0-unstable-2025-08-19
Date: Wed, 20 Aug 2025 00:56:17 +0000
Message-ID: <435137.patch.ea6f0954d94c@nixpkgs.nixlore.dev>
In-Reply-To: <435137@nixpkgs.nixlore.dev>
References: <435137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435137/commits/ea6f0954d94c71fb6145b6e852134d9dc43f3468
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 3238928b585e..8a53b1a6b7fd 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-08-11";
+  version = "0-unstable-2025-08-19";
 
   src = fetchFromGitHub {
     owner = "LadybirdWebBrowser";
     repo = "ladybird";
-    rev = "a64cee528c5b387d45441da80f6c887399d4affb";
-    hash = "sha256-YtWh5Unny3IU0+81N8riGDJJAtethO1g04cxNap520s=";
+    rev = "658477620afe4c14b936227d1c8307b2dea56267";
+    hash = "sha256-WkEgZP5Ci0mlNDGq++93v4coz36dhp+kXtlKQu1xnVM=";
   };
 
   postPatch = ''
