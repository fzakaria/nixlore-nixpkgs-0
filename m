From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-cmark: 0.8.0 -> 0.9.0
Date: Tue, 29 Sep 2026 06:37:42 +0000
Message-ID: <568157.patch.0c89bbc7042b@nixpkgs.nixlore.dev>
In-Reply-To: <568157@nixpkgs.nixlore.dev>
References: <568157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568157/commits/0c89bbc7042be1d2584ca9dc32d6176ffeda58dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-cmark/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-cmark/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-cmark/package.nix
index c6464db67e6b..cee3b9df870f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-cmark/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-cmark/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-cmark";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "swiftlang";
     repo = "swift-cmark";
     tag = finalAttrs.version;
-    hash = "sha256-0pyZ5yQRsbiKwz2XT8N6dMwCLcmM28qQOrxHcV6uH7g=";
+    hash = "sha256-SSStMxpFtI6WpQUbVL6VJuHH+0s0fSZXstbat4J+Fdk=";
   };
 
   strictDeps = true;
