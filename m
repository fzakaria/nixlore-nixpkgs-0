From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yetris: split outputs: man, out
Date: Thu, 22 Jan 2026 15:05:20 +0000
Message-ID: <482707.patch.875d2c9916c1@nixpkgs.nixlore.dev>
In-Reply-To: <482707@nixpkgs.nixlore.dev>
References: <482707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482707/commits/875d2c9916c1f8b409fa2e61d3e196d19ac2502e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces closure size

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ye/yetris/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ye/yetris/package.nix b/pkgs/by-name/ye/yetris/package.nix
index d460242a8af8..76d4740dcca0 100644
--- a/pkgs/by-name/ye/yetris/package.nix
+++ b/pkgs/by-name/ye/yetris/package.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "yetris";
   version = "2.3.0";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "alexdantas";
     repo = "yetris";
