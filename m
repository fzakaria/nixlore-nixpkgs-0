From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: 1.26.29 -> 1.26.30
Date: Sun, 25 Oct 2026 12:44:56 +0000
Message-ID: <578789.patch.4fd9b568f7f7@nixpkgs.nixlore.dev>
In-Reply-To: <578789@nixpkgs.nixlore.dev>
References: <578789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578789/commits/4fd9b568f7f73122413965282345af39ef3b40e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veracrypt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index 4ed9843fc890..a9b4a113c318 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "veracrypt";
-  version = "1.26.29";
+  version = "1.26.30";
 
   src = fetchFromGitHub {
     owner = "veracrypt";
     repo = "VeraCrypt";
     tag = "VeraCrypt_${finalAttrs.version}";
-    hash = "sha256-Q+WUz8F63cP9/KlZUn9xLu2V9wO4FeY7AtErE1T9Km4=";
+    hash = "sha256-sjccuVsHU9C76tgRRw8Ew8scaDOT900+/7SnpqRjPRQ=";
   };
 
   patches = [
