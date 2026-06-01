From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] urdfdom-headers: 2.0.1 -> 3.0.0
Date: Mon, 01 Jun 2026 15:51:27 +0000
Message-ID: <526762.patch.244fbfdc1fb6@nixpkgs.nixlore.dev>
In-Reply-To: <526762@nixpkgs.nixlore.dev>
References: <526762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526762/commits/244fbfdc1fb6149c2da61c1cd3c9e59c60580e0f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ros/urdfdom_headers/compare/2.0.1...3.0.0
---
 pkgs/by-name/ur/urdfdom-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/urdfdom-headers/package.nix b/pkgs/by-name/ur/urdfdom-headers/package.nix
index 20c19dda0f25..48965207c181 100644
--- a/pkgs/by-name/ur/urdfdom-headers/package.nix
+++ b/pkgs/by-name/ur/urdfdom-headers/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "urdfdom-headers";
-  version = "2.0.1";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "ros";
     repo = "urdfdom_headers";
     tag = finalAttrs.version;
-    hash = "sha256-tBNoG5gH3haZETUlI4Pn1mg14T/sMil9n/iSzjJC+Rg=";
+    hash = "sha256-9bKUuHKSzYiKNDbZwMkB9rbeDC1CUv4X8wDBKkuJkp8=";
   };
 
   patches = [
