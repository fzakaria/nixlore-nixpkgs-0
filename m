From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplex-chat-desktop: 7.1.4 -> 7.1.5
Date: Mon, 30 Nov 2026 00:09:25 +0000
Message-ID: <595307.patch.af0db2528a76@nixpkgs.nixlore.dev>
In-Reply-To: <595307@nixpkgs.nixlore.dev>
References: <595307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595307/commits/af0db2528a761b2c5af138b68bc338ad4705df7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14855b4f1a65217be0dc36169c9f6f7d236a3fa1)
---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 153545348621..23128e42da5a 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -7,16 +7,16 @@
 
 let
   pname = "simplex-chat-desktop";
-  version = "7.1.4";
+  version = "7.1.5";
 
   sources = {
     "aarch64-linux" = fetchurl {
       url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-aarch64.AppImage";
-      hash = "sha256-8D7RaGvuA+bLAmxBOd2k7TECd7LPaTe+PMfVBMZoJuY=";
+      hash = "sha256-jv/XxZLvfwB2n0K8pCDktptQWjDM9yAFJ42WqIGG/Hw=";
     };
     "x86_64-linux" = fetchurl {
       url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
-      hash = "sha256-4sp3gzvVGyPKWAIUASQ51ZViltGWmvADWEFaGU+q7sk=";
+      hash = "sha256-vDIWd1ghsNL4tNAqBESHQ8ZHerWkWByuY+H2/HpO7m0=";
     };
   };
 
