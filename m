From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundler: 2.7.2 -> 4.0.4
Date: Sun, 28 Dec 2025 14:35:20 +0000
Message-ID: <474813.patch.138491fedada@nixpkgs.nixlore.dev>
In-Reply-To: <474813@nixpkgs.nixlore.dev>
References: <474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474813/commits/138491fedada64414ca8274b5911b11b2d1fe038
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundler/package.nix                     | 4 ++--
 pkgs/development/interpreters/ruby/rubygems/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index 7a35a7ace0b5..2a45487f96c1 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "2.7.2";
-  source.sha256 = "sha256-Heyvni4ay5G2WGopJcjz9tojNKgnMaYv8t7RuDwoOHE=";
+  version = "4.0.4";
+  source.sha256 = "sha256-0PlLe6F2ZmiWMY5Bn5oMxVtpiHS//sZMwzU3YRxhvRY=";
   dontPatchShebangs = true;
 
   postFixup = ''
diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
index 676ffbaf6b37..84f2c97bf582 100644
--- a/pkgs/development/interpreters/ruby/rubygems/default.nix
+++ b/pkgs/development/interpreters/ruby/rubygems/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rubygems";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchurl {
     url = "https://rubygems.org/rubygems/rubygems-${version}.tgz";
-    hash = "sha256-9fcopAYDdz7sGlwIV2k0heehGGGfaucNzs5sLnGRKaA=";
+    hash = "sha256-iWaKjquhpTxvUlIhq1jP6QHa5BdltvXnrSvZwxGUIeg=";
   };
 
   patches = [
