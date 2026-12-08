From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flex: fix license
Date: Tue, 08 Dec 2026 16:05:54 +0000
Message-ID: <599461.patch.2b191738797d@nixpkgs.nixlore.dev>
In-Reply-To: <599461@nixpkgs.nixlore.dev>
References: <599461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599461/commits/2b191738797d26e7f770ec9f60b8400138ca263b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flex is licensed under the BSD-3-Clause-flex license.

(cherry picked from commit f0b1bec59564cbb08be08732e9f2fcff54df0c72)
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
