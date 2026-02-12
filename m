From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simpledbus: correct license
Date: Thu, 12 Feb 2026 04:17:50 +0000
Message-ID: <489658.patch.44fe198287a2@nixpkgs.nixlore.dev>
In-Reply-To: <489658@nixpkgs.nixlore.dev>
References: <489658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489658/commits/44fe198287a242e80b49d39becd50be08c0be3ec
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    # see https://github.com/simpleble/simpleble/releases/tag/v0.9.0 for license change
---
 pkgs/by-name/si/simpledbus/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simpledbus/package.nix b/pkgs/by-name/si/simpledbus/package.nix
index b86db86660d5..1c1b91098107 100644
--- a/pkgs/by-name/si/simpledbus/package.nix
+++ b/pkgs/by-name/si/simpledbus/package.nix
@@ -40,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ wrapper for libdbus-1";
     homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
-    license = lib.licenses.gpl3Only;
+    # SimpleBLE (which SimpleDBus is part of) is under the Business Source License 1.1 (BUSL-1.1)
+    # since version 0.9.0
+    license = lib.licenses.bsl11;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ aciceri ];
   };
