From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemini-cli-bin: 0.22.5 -> 0.24.4
Date: Mon, 12 Jan 2026 11:30:35 +0000
Message-ID: <479314.patch.b5a387f3505e@nixpkgs.nixlore.dev>
In-Reply-To: <479314@nixpkgs.nixlore.dev>
References: <479314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479314/commits/b5a387f3505eedc6e16b7f445b85f609064403d3
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google-gemini/gemini-cli/releases/tag/v0.24.4
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index be2df516208d..976a8ed25215 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.22.5";
+  version = "0.24.4";
 
   src = fetchurl {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini.js";
-    hash = "sha256-g6b45+EWBiZ6Ij0nXp0L5jBW8wv1y0KK5CgiThk8Y7U=";
+    hash = "sha256-xteIV43P5qPOamxsGjCXeCkd1zQmNNbMhvzSWc26DQU=";
   };
 
   dontUnpack = true;
