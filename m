From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rstudio: v2025.09.0+387 -> v2025.09.1+401
Date: Mon, 24 Nov 2025 10:50:05 +0000
Message-ID: <464533.patch.e4f1fe385ed8@nixpkgs.nixlore.dev>
In-Reply-To: <464533@nixpkgs.nixlore.dev>
References: <464533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464533/commits/e4f1fe385ed8865399682eb40d946308e380cadf
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple update to bugfix release

(cherry picked from commit 8d4ac26d1d4b3b50942db7d53c1a006005351408)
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
