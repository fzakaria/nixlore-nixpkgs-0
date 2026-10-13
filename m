From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/54] swiftPackages.swift-testing: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Tue, 13 Oct 2026 03:50:30 +0000
Message-ID: <573476.patch.fd497001eff5@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/fd497001eff554ce902b9b582cdfe8282881e1a6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-testing/package.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
index 96d7f75b637f..faa145477caa 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
@@ -3,6 +3,7 @@
   cmake,
   createToolchainStubsHook,
   fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
   ninja,
   stdenv,
   swift,
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     createToolchainStubsHook
+    fixUnhelpfulCmakeRpathsHook
     ninja
     swift'
   ];
