From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] rtl8192su-firmware: fix version date
Date: Fri, 07 Aug 2026 01:26:46 +0000
Message-ID: <550063.patch.e8c1d30926ff@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/e8c1d30926ff5db452876157f55f70980bbc849a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chunkeey/rtl8192su/commit/c00112c9a14133290fe30bd3b44e45196994cb1c was made at 2016-12-17
---
 pkgs/by-name/rt/rtl8192su-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl8192su-firmware/package.nix b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
index ae78bc92c8d9..765237491040 100644
--- a/pkgs/by-name/rt/rtl8192su-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "rtl8192su-firmware";
-  version = "0-unstable-2016-10-05";
+  version = "0-unstable-2016-12-17";
 
   src = fetchFromGitHub {
     owner = "chunkeey";
