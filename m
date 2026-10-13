From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/54] swiftPackages.swift-corelibs-xctest: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Tue, 13 Oct 2026 03:50:21 +0000
Message-ID: <573476.patch.cc3fdf7f25b2@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/cc3fdf7f25b2a745387e1f06e41a27f85fe920e4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swift-corelibs-xctest/package.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix
index 9d1841a4a44f..46052b9c4015 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-xctest/package.nix
@@ -3,6 +3,7 @@
   cmake,
   createToolchainStubsHook,
   fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
   ninja,
   stdenv,
   swift-corelibs-foundation,
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     createToolchainStubsHook
+    fixUnhelpfulCmakeRpathsHook
     ninja
     swift
   ];
