From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/82] swiftPackages.swiftly: 1.1.3 -> 1.2.0
Date: Wed, 14 Oct 2026 12:58:27 +0000
Message-ID: <574002.patch.ec440a3acdb8@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/ec440a3acdb8aef906dacc87fb7e7f48c3cf9f98
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/swiftlang/swiftly/releases/tag/1.2.0
---
 .../compilers/swift/by-name/sw/swiftly/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix
index 641701129e2c..acb195956417 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix
@@ -15,18 +15,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swiftly";
-  version = "1.1.3";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "swiftlang";
     repo = "swiftly";
     tag = finalAttrs.version;
-    hash = "sha256-VFgmgo69Q4Y8Je0SMdB3jKGt9lNoVYAaUhSuK3RUkFE=";
+    hash = "sha256-ijBwS74sR/gY2KXO20av8OCk40318vB1W2tm1HzOlbE=";
   };
 
   swiftpmDeps = fetchSwiftPMDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-1KfyrQXE1HaO9WsuskzgiiEZxM/oelp40Jwzr8xJEL4=";
+    hash = "sha256-YjhqIt3e808GYEgH81dh2Uq8/2BpMQ6kjY9JAwEahe0=";
   };
 
   strictDeps = true;
