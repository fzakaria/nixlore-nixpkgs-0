From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redact: 0.21.28 -> 0.21.34
Date: Wed, 02 Dec 2026 16:00:53 +0000
Message-ID: <596687.patch.506014bd4581@nixpkgs.nixlore.dev>
In-Reply-To: <596687@nixpkgs.nixlore.dev>
References: <596687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596687/commits/506014bd45818ffe58d342e00a367a1d604090db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redact/package.nix b/pkgs/by-name/re/redact/package.nix
index a4ca8b78aaa7..61e51f7476e9 100644
--- a/pkgs/by-name/re/redact/package.nix
+++ b/pkgs/by-name/re/redact/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "redact";
-  version = "0.21.28";
+  version = "0.21.34";
   src = fetchurl {
     url = "https://update-desktop.redact.dev/build/Redact-${version}.AppImage";
-    hash = "sha256-YubwGhmRLuZ74pTIZvvHybq79puK2J9xSJ4IxD3hLpw=";
+    hash = "sha256-2Sdzo5pA+9JSzoyFo300wQVsGE5GhYxombH4Us92byA=";
   };
   appimageContents = appimageTools.extract { inherit pname src version; };
 in
