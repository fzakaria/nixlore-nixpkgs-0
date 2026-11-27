From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipekit: 8.6.1 -> 8.11.2
Date: Fri, 27 Nov 2026 14:14:01 +0000
Message-ID: <594192.patch.331ce8cd5fef@nixpkgs.nixlore.dev>
In-Reply-To: <594192@nixpkgs.nixlore.dev>
References: <594192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594192/commits/331ce8cd5fef041958973ddf3a9371704c2028c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipekit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipekit/package.nix b/pkgs/by-name/pi/pipekit/package.nix
index 1c00dcd16571..d7fe0a2077da 100644
--- a/pkgs/by-name/pi/pipekit/package.nix
+++ b/pkgs/by-name/pi/pipekit/package.nix
@@ -10,7 +10,7 @@ let
   sources = {
     "x86_64-linux" = {
       suffix = "linux_amd64";
-      hash = "sha256-pSiV0Ue7HXb2KD0yJx3o2JB1aXXR4lIU1GUUSwbmNew=";
+      hash = "sha256-dEKRgyvMHGbCAhQ9oWTVOf8EuT+3tmgS+DNAb6zItSE=";
     };
     "aarch64-linux" = {
       suffix = "linux_arm64";
@@ -22,7 +22,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pipekit";
-  version = "8.6.1";
+  version = "8.11.2";
 
   __structuredAttrs = true;
   strictDeps = true;
