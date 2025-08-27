From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stratisd: 3.8.3 -> 3.8.4
Date: Wed, 27 Aug 2025 20:48:15 +0000
Message-ID: <437670.patch.41e90fc02257@nixpkgs.nixlore.dev>
In-Reply-To: <437670@nixpkgs.nixlore.dev>
References: <437670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437670/commits/41e90fc022572de4c1c83e24037ded43de7ceea6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stratis-storage/stratisd/compare/stratisd-v3.8.3...stratisd-v3.8.4
---
 pkgs/by-name/st/stratisd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stratisd/package.nix b/pkgs/by-name/st/stratisd/package.nix
index d88d1ab2f603..bb8a40020e53 100644
--- a/pkgs/by-name/st/stratisd/package.nix
+++ b/pkgs/by-name/st/stratisd/package.nix
@@ -30,18 +30,18 @@
 
 stdenv.mkDerivation rec {
   pname = "stratisd";
-  version = "3.8.3";
+  version = "3.8.4";
 
   src = fetchFromGitHub {
     owner = "stratis-storage";
     repo = "stratisd";
     tag = "stratisd-v${version}";
-    hash = "sha256-5OIYK++ldVxri0Rfb0Kq8qRo3tNpYsNn9iInnBuETAg=";
+    hash = "sha256-cwaoRn54giX1h9qg3vkmYELfnZ/+aQlSEnaipMdzFfk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-+5lXgzg5iniD4J0CARQYfIn1KT64BHryJrsnEO5qY2s=";
+    hash = "sha256-UOfSpy9vE0wezjyKXtE0FQ0iB44EhU36C+kDL+PpN70=";
   };
 
   postPatch = ''
