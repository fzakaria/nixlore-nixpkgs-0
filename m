From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-menugen: set license
Date: Tue, 05 May 2026 19:13:49 +0000
Message-ID: <516989.patch.ab481c5c42c9@nixpkgs.nixlore.dev>
In-Reply-To: <516989@nixpkgs.nixlore.dev>
References: <516989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516989/commits/ab481c5c42c962c25f847a42b1b720f4ad1e414e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason: could not find any license in the source code
---
 pkgs/by-name/ro/rofi-menugen/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/rofi-menugen/package.nix b/pkgs/by-name/ro/rofi-menugen/package.nix
index 2b5ac7ed0281..55fd7ac1f2a7 100644
--- a/pkgs/by-name/ro/rofi-menugen/package.nix
+++ b/pkgs/by-name/ro/rofi-menugen/package.nix
@@ -34,5 +34,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/octotep/menugen";
     maintainers = [ ];
     platforms = lib.platforms.all;
+    license = lib.licenses.unfree;
   };
 }
