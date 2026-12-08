From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flex: fix license
Date: Tue, 08 Dec 2026 16:05:42 +0000
Message-ID: <599460.patch.bbb6363f6501@nixpkgs.nixlore.dev>
In-Reply-To: <599460@nixpkgs.nixlore.dev>
References: <599460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599460/commits/bbb6363f6501b200cc6500d7893c22762dba60a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flex is licensed under the BSD-3-Clause-flex license.

(cherry picked from commit f0b1bec59564cbb08be08732e9f2fcff54df0c72)
---
 pkgs/development/tools/parsing/flex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index fb1b9a601ac3..9e980e894538 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/westes/flex";
     description = "Fast lexical analyser generator";
-    license = lib.licenses.bsd2;
+    license = lib.licenses.bsd3Flex;
     platforms = lib.platforms.unix;
   };
 }
