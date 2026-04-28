From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsoncpp: 1.9.7 -> 1.9.7-unstable-2026-04-23
Date: Tue, 28 Apr 2026 05:38:05 +0000
Message-ID: <514317.patch.55f3e8bd63d2@nixpkgs.nixlore.dev>
In-Reply-To: <514317@nixpkgs.nixlore.dev>
References: <514317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514317/commits/55f3e8bd63d2b5cf5f6f00f42163ce7c127cfc53
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PolybarFull requires commit: https://github.com/open-source-parsers/jsoncpp/commit/c67034e4b4c722579ee15fddb8e4af8f04252b08

Which is also useful for any other application depending on jsoncpp. See: https://github.com/NixOS/nixpkgs/pull/513700
---
 pkgs/by-name/js/jsoncpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsoncpp/package.nix b/pkgs/by-name/js/jsoncpp/package.nix
index 973cffb3a41c..884af1186332 100644
--- a/pkgs/by-name/js/jsoncpp/package.nix
+++ b/pkgs/by-name/js/jsoncpp/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jsoncpp";
-  version = "1.9.7";
+  version = "1.9.7-unstable-2026-04-23";
 
   outputs = [
     "out"
@@ -21,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "open-source-parsers";
     repo = "jsoncpp";
-    rev = finalAttrs.version;
-    sha256 = "sha256-rf8d2UNTVEZhuiyChK2XnUbfGDvsfXnKADhaSp8qBwQ=";
+    rev = "755d0a69d7109d465db6196a3c7e1c6f3c62a48f";
+    hash = "sha256-FfFZPbAZjeD//00TdVsAI8yXFcZ8Uiy3cBkyyqYZgrg=";
   };
 
   /*
