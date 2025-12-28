From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubygems: 3.7.2 -> 4.0.3
Date: Sun, 28 Dec 2025 14:35:19 +0000
Message-ID: <474813.patch.f3de0f089469@nixpkgs.nixlore.dev>
In-Reply-To: <474813@nixpkgs.nixlore.dev>
References: <474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474813/commits/f3de0f08946973ae3cb8ffe1280fb629712c8b5f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/rubygems/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
index f79ecf4fa0da..676ffbaf6b37 100644
--- a/pkgs/development/interpreters/ruby/rubygems/default.nix
+++ b/pkgs/development/interpreters/ruby/rubygems/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rubygems";
-  version = "3.7.2";
+  version = "4.0.3";
 
   src = fetchurl {
     url = "https://rubygems.org/rubygems/rubygems-${version}.tgz";
-    hash = "sha256-7+zgEiWlMvS1LPh2TSCgDg0p7W+Fsz2TAt9IlqkPpas=";
+    hash = "sha256-9fcopAYDdz7sGlwIV2k0heehGGGfaucNzs5sLnGRKaA=";
   };
 
   patches = [
