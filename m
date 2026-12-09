From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stratisd: 3.9.4 -> 3.9.5
Date: Wed, 09 Dec 2026 02:03:27 +0000
Message-ID: <599669.patch.5352030020aa@nixpkgs.nixlore.dev>
In-Reply-To: <599669@nixpkgs.nixlore.dev>
References: <599669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599669/commits/5352030020aa4066156abeaa4564756fc88373de
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stratis-storage/stratisd/compare/stratisd-v3.9.4...stratisd-v3.9.5
---
 pkgs/by-name/st/stratisd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stratisd/package.nix b/pkgs/by-name/st/stratisd/package.nix
index c1aa50721292..c36e8c0aebf5 100644
--- a/pkgs/by-name/st/stratisd/package.nix
+++ b/pkgs/by-name/st/stratisd/package.nix
@@ -30,18 +30,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stratisd";
-  version = "3.9.4";
+  version = "3.9.5";
 
   src = fetchFromGitHub {
     owner = "stratis-storage";
     repo = "stratisd";
     tag = "stratisd-v${finalAttrs.version}";
-    hash = "sha256-SMYYAyPElgRh2cCwLzviv0ydn1aUq70/9cNqx+fOGUA=";
+    hash = "sha256-wbbGsv++FRqRoBamIMWAKrCzPrmsL6S/Kvh9XSNyEPg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-cFsX5iUv3RfxwWuBeiM/nVZKwUeP3zlWV+BlxuUfG0Q=";
+    hash = "sha256-oIxRS7YsopqgZKXDfgHtwllbyY9ZMYjHokIZkgPXTHc=";
   };
 
   postPatch = ''
