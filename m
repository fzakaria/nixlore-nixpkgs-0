From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] rofi-menugen: fix version date
Date: Fri, 07 Aug 2026 01:27:08 +0000
Message-ID: <550063.patch.3288bf6ea0e0@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/3288bf6ea0e02b2dba3eef8e8e96e8dcdc516d62
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octotep/menugen/commit/168efd2608fdb88b1aff3e0244bda8402169f207 was made at 2016-02-16
---
 pkgs/by-name/ro/rofi-menugen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-menugen/package.nix b/pkgs/by-name/ro/rofi-menugen/package.nix
index 55fd7ac1f2a7..0b3f7cf336e2 100644
--- a/pkgs/by-name/ro/rofi-menugen/package.nix
+++ b/pkgs/by-name/ro/rofi-menugen/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "rofi-menugen";
-  version = "0-unstable-2015-12-28";
+  version = "0-unstable-2016-02-16";
 
   src = fetchFromGitHub {
     owner = "octotep";
