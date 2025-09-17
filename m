From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamlib_4: 4.6.2 -> 4.6.5
Date: Wed, 17 Sep 2025 23:49:52 +0000
Message-ID: <443905.patch.76effa33364f@nixpkgs.nixlore.dev>
In-Reply-To: <443905@nixpkgs.nixlore.dev>
References: <443905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443905/commits/76effa33364f21c8761344427ee0465e64cf0e6e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hamlib/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hamlib/4.nix b/pkgs/development/libraries/hamlib/4.nix
index 36aaee94df1c..d4a542850982 100644
--- a/pkgs/development/libraries/hamlib/4.nix
+++ b/pkgs/development/libraries/hamlib/4.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "hamlib";
-  version = "4.6.2";
+  version = "4.6.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/hamlib/hamlib-${version}.tar.gz";
-    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
+    hash = "sha256-kNbx26WUF8APj0VFExx+/TGTDNDheFmJgKghBCXjhS4=";
   };
 
   strictDeps = true;
