From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-11-24 -> 0-unstable-2025-12-01
Date: Fri, 05 Dec 2025 19:10:23 +0000
Message-ID: <468199.patch.32d66c611e0b@nixpkgs.nixlore.dev>
In-Reply-To: <468199@nixpkgs.nixlore.dev>
References: <468199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468199/commits/32d66c611e0b103794cba13689379fa397fb4a97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 18d3abb17da3..f7199744612f 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-11-24";
+  version = "0-unstable-2025-12-01";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "ad51ae48c533ad6a7d5f70c1477beb0f853cb107";
-    hash = "sha256-HB5h75jaJ9gPaxCuS7OlPcCZfukVycT6yYq1NrxpwAA=";
+    rev = "845679e472b40f092d574d1bcb71e9e95d3366da";
+    hash = "sha256-6aB6sBDh/0XGLK3M206oxCTBPqy+AbDJL4DrvNbSFU4=";
     fetchSubmodules = true;
   };
 
