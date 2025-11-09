From: "sportshead" <me@sportshead.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base16-schemes: 0-unstable-2025-06-04 -> 0-unstable-2025-11-08
Date: Sun, 09 Nov 2025 21:05:20 +0000
Message-ID: <460157.patch.812abc85bd9b@nixpkgs.nixlore.dev>
In-Reply-To: <460157@nixpkgs.nixlore.dev>
References: <460157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460157/commits/812abc85bd9bdefd59efe645f911c373e49d9ec7
X-GitHub-Login: sportshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/tinted-theming/schemes/compare/28c26a621123ad4ebd5bbfb34ab39421c0144bdd..4ac26dc99141c1b2a26eb7fefe46e22e07eec77c
---
 pkgs/by-name/ba/base16-schemes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
index 6edb3a44086d..687a7a6e3066 100644
--- a/pkgs/by-name/ba/base16-schemes/package.nix
+++ b/pkgs/by-name/ba/base16-schemes/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "base16-schemes";
-  version = "0-unstable-2025-06-04";
+  version = "0-unstable-2025-11-08";
 
   src = fetchFromGitHub {
     owner = "tinted-theming";
     repo = "schemes";
-    rev = "de3eeb6add0a6051bfc717684e36c8c9a78a1812";
-    hash = "sha256-C8VZuwzaQfNYbQQcc0Fh4RS+1nqc6j+IOy80NGmV4IQ=";
+    rev = "4ac26dc99141c1b2a26eb7fefe46e22e07eec77c";
+    hash = "sha256-pr+RtDs+3qo0v7ZXfcSdtP0PoDDPU9EHw2Oe5EUwWtQ=";
   };
 
   installPhase = ''
