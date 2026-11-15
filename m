From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvm-libs: 23.11.0 -> 23.16.0
Date: Sun, 15 Nov 2026 11:47:23 +0000
Message-ID: <588562.patch.7847af28f7cc@nixpkgs.nixlore.dev>
In-Reply-To: <588562@nixpkgs.nixlore.dev>
References: <588562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588562/commits/7847af28f7cc9508295b72f88db481367a964105
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/greenbone/gvm-libs/compare/v23.11.0...v23.16.0

Changelog: https://github.com/greenbone/gvm-libs/releases/tag/v23.16.0
---
 pkgs/by-name/gv/gvm-libs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gv/gvm-libs/package.nix b/pkgs/by-name/gv/gvm-libs/package.nix
index c3eb06b4e2fc..679d8e947e86 100644
--- a/pkgs/by-name/gv/gvm-libs/package.nix
+++ b/pkgs/by-name/gv/gvm-libs/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gvm-libs";
-  version = "23.11.0";
+  version = "23.16.0";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-libs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GsZMk5Z0epLtRFfR2duzXgkparu5JMY3uUm8uNnyI9w=";
+    hash = "sha256-uNYWzFuc3mNpy5lpGETVif+P5+PD56dUUAPKQSMA4Do=";
   };
 
   postPatch = ''
