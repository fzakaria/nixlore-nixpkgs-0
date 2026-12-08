From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flex: fix license
Date: Tue, 08 Dec 2026 15:19:17 +0000
Message-ID: <599380.patch.f0b1bec59564@nixpkgs.nixlore.dev>
In-Reply-To: <599380@nixpkgs.nixlore.dev>
References: <599380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599380/commits/f0b1bec59564cbb08be08732e9f2fcff54df0c72
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flex is licensed under the BSD-3-Clause-flex license.
---
 pkgs/by-name/fl/flex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flex/package.nix b/pkgs/by-name/fl/flex/package.nix
index 420322fa2e3e..0367c8b2c94a 100644
--- a/pkgs/by-name/fl/flex/package.nix
+++ b/pkgs/by-name/fl/flex/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/westes/flex";
     description = "Fast lexical analyser generator";
-    license = lib.licenses.bsd2;
+    license = lib.licenses.bsd3Flex;
     platforms = lib.platforms.unix;
   };
 })
