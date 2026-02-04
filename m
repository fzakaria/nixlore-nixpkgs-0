From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] simplebluez: fix license
Date: Wed, 04 Feb 2026 10:22:56 +0000
Message-ID: <486879.patch.9530941b224c@nixpkgs.nixlore.dev>
In-Reply-To: <486879@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879/commits/9530941b224c7ab1ad99f844c608edca114f8dc1
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/simpleble/simpleble/releases/tag/v0.9.0 for
license change
---
 pkgs/by-name/si/simplebluez/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplebluez/package.nix b/pkgs/by-name/si/simplebluez/package.nix
index 7d61526657de..c365edb6e432 100644
--- a/pkgs/by-name/si/simplebluez/package.nix
+++ b/pkgs/by-name/si/simplebluez/package.nix
@@ -40,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ abstraction layer for BlueZ over DBus";
     homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
-    license = lib.licenses.gpl3Only;
+    # SimpleBLE (which SimpleBluez is part of) is under the Business Source License 1.1 (BUSL-1.1)
+    # since version 0.9.0
+    license = lib.licenses.bsl11;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ aciceri ];
   };
