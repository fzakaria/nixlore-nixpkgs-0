From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-cabal-hashes: set license
Date: Mon, 04 May 2026 09:41:24 +0000
Message-ID: <516403.patch.f86fd3a33dbc@nixpkgs.nixlore.dev>
In-Reply-To: <516403@nixpkgs.nixlore.dev>
References: <516403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516403/commits/f86fd3a33dbcfc295c8530fbb41d2b5c129d03f0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: $src/LICENSE
---
 pkgs/data/misc/hackage/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index 59ad90bc350a..976f1b187aa8 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -10,4 +10,7 @@ fetchurl (finalAttrs: {
   pname = "all-cabal-hashes";
   version = lib.substring 0 7 pin.commit;
   passthru.updateScript = ../../../../maintainers/scripts/haskell/update-hackage.sh;
+  meta = {
+    license = lib.licenses.mit;
+  };
 })
