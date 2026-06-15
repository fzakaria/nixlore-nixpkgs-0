From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redact: 0.21.18 -> 0.21.28
Date: Mon, 15 Jun 2026 02:05:47 +0000
Message-ID: <531842.patch.fb890423750b@nixpkgs.nixlore.dev>
In-Reply-To: <531842@nixpkgs.nixlore.dev>
References: <531842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531842/commits/fb890423750b1474d3ea595933b0420e87da2542
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redact/package.nix b/pkgs/by-name/re/redact/package.nix
index b78cc8ef5c1e..8900ffa991f1 100644
--- a/pkgs/by-name/re/redact/package.nix
+++ b/pkgs/by-name/re/redact/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "redact";
-  version = "0.21.18";
+  version = "0.21.28";
   src = fetchurl {
     url = "https://update-desktop.redact.dev/build/Redact-${version}.AppImage";
-    hash = "sha256-NnOQIVv/Y4C+qR5TsXh7rQq/WOYd7Vdtfru4x78djZA=";
+    hash = "sha256-YubwGhmRLuZ74pTIZvvHybq79puK2J9xSJ4IxD3hLpw=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname src version; };
 in
