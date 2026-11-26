From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-certificates: 1.21.1 -> 1.21.2
Date: Thu, 26 Nov 2026 11:00:46 +0000
Message-ID: <593564.patch.c7682aa68257@nixpkgs.nixlore.dev>
In-Reply-To: <593564@nixpkgs.nixlore.dev>
References: <593564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593564/commits/c7682aa68257c65c37a8bf4e88aa8a6b294146ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-certificates/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
index e3ff48bb7c67..7f956597d68d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
@@ -19,7 +19,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-certificates";
-  version = "1.21.1";
+  version = "1.21.2";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-certificates";
     tag = finalAttrs.version;
-    hash = "sha256-kDZ0YWvQHT0WaEvcGhPj7dXUgxgWHGu5d5vOGZ89Psg=";
+    hash = "sha256-hMJhooe5sEd6i3Uw3DsM9c5oDTkj+JitzKdOYjR590Y=";
   };
 
   postPatch = ''
