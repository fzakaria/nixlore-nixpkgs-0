From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gefyra: 2.5.3 -> 2.5.4
Date: Sat, 25 Jul 2026 16:22:33 +0000
Message-ID: <545663.patch.eccd9ad21680@nixpkgs.nixlore.dev>
In-Reply-To: <545663@nixpkgs.nixlore.dev>
References: <545663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545663/commits/eccd9ad2168045b230d747768ee2dd5c45c74865
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gefyra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
index 1a5bf842ad90..e840748d61d6 100644
--- a/pkgs/by-name/ge/gefyra/package.nix
+++ b/pkgs/by-name/ge/gefyra/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gefyra";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchzip {
     url = "https://github.com/gefyrahq/gefyra/releases/download/${finalAttrs.version}/gefyra-${finalAttrs.version}-linux-amd64.zip";
-    hash = "sha256-0bSFeXvoLmlVwOfTEWpnXt3yHm7YwSoo5W9u4yPccHo=";
+    hash = "sha256-C7HNGRcqW/eGOvvVstxQaddAx3oBMAprAM5Tt6zWjAM=";
     stripRoot = false;
   };
 
