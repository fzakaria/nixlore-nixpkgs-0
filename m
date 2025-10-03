From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: v2025.09.0+387 -> v2025.09.1+401
Date: Fri, 03 Oct 2025 08:04:57 +0000
Message-ID: <448170.patch.8d4ac26d1d4b@nixpkgs.nixlore.dev>
In-Reply-To: <448170@nixpkgs.nixlore.dev>
References: <448170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448170/commits/8d4ac26d1d4b3b50942db7d53c1a006005351408
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple update to bugfix release
---
 pkgs/by-name/rs/rstudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 49ba9ec88850..94ee478ea25f 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -88,13 +88,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "RStudio";
-  version = "2025.09.0+387";
+  version = "2025.09.1+401";
 
   src = fetchFromGitHub {
     owner = "rstudio";
     repo = "rstudio";
     tag = "v${version}";
-    hash = "sha256-je2nfWIToGGizWyH/YbhtD4XhtP39qUIhatzDOUnsSc=";
+    hash = "sha256-FVK/1trMVFEv17HbUpaISC9gyE2HBKtdZWjxbgdXALc=";
   };
 
   # sources fetched into _deps via cmake's FetchContent
