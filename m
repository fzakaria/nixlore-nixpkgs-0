From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lasuite-docs-frontend: 3.4.1 -> 3.4.2
Date: Fri, 18 Jul 2025 15:49:35 +0000
Message-ID: <426422.patch.9ab0a5384276@nixpkgs.nixlore.dev>
In-Reply-To: <426422@nixpkgs.nixlore.dev>
References: <426422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426422/commits/9ab0a5384276f5a00ce4b72fa74d7d02ec52e7f2
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/docs/releases/tag/v3.4.2
https://github.com/suitenumerique/docs/compare/v3.4.1...v3.4.2
---
 pkgs/by-name/la/lasuite-docs-frontend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index a0ef034740d7..de5d31a94019 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lasuite-docs-frontend";
-  version = "3.4.1";
+  version = "3.4.2";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-QAWwyFp9l+C0XfVu975zjiv61e/S2nYKkUSv4/p7gxw=";
+    hash = "sha256-uo49y+tJXdc8gfFIHSIEk0DEowMsHWA64IxlHpFHUTU=";
   };
 
   sourceRoot = "source/src/frontend";
