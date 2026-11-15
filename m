From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endless-sky: 0.11.3 -> 0.11.4
Date: Sun, 15 Nov 2026 07:53:14 +0000
Message-ID: <588505.patch.32231ad2c4dc@nixpkgs.nixlore.dev>
In-Reply-To: <588505@nixpkgs.nixlore.dev>
References: <588505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588505/commits/32231ad2c4dc286b7d0375d8bf7d1cc430f148ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 21a88c669aa7..3381348d0315 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "endless-sky";
-  version = "0.11.3";
+  version = "0.11.4";
 
   src = fetchFromGitHub {
     owner = "endless-sky";
     repo = "endless-sky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ja8gJK/cgQW7gts4ACEB5G0E619U5fqoDObxH1i7koU=";
+    hash = "sha256-5IvArrgVzYHV2TWVU8dXaT8nytFLg9bOoKKDJmRTzFE=";
   };
 
   __structuredAttrs = true;
