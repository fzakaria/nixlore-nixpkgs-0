From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozillavpn: 2.39.0 -> 2.40.0
Date: Sun, 25 Oct 2026 02:50:05 +0000
Message-ID: <578608.patch.6127de65c630@nixpkgs.nixlore.dev>
In-Reply-To: <578608@nixpkgs.nixlore.dev>
References: <578608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578608/commits/6127de65c630ba641bb999500a6f48728cdfe377
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9245a159f8cbff146b09613fd2a5b188308dccd7)
---
 pkgs/by-name/mo/mozillavpn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index 365d85d8fff1..f0e101509d9a 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mozillavpn";
-  version = "2.39.0";
+  version = "2.40.0";
   src = fetchFromGitHub {
     owner = "mozilla-mobile";
     repo = "mozilla-vpn-client";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-XEEvH+FBYZVUva8KwPSubFd6+bhdwqxrYk/tBgJve6g=";
+    hash = "sha256-UjqcunkOS9pTBCRk2R9zzzNwbHZMGfHuzzhwBZYy5c4=";
   };
   patches = [
   ];
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src patches;
-    hash = "sha256-+CdJtFsmjS/y2oMv8mV317alc2oM0eUVj6aTuVMhv64=";
+    hash = "sha256-8u6nlVXSyrfRA7/5Q8BJzdWJiDRa9ODHQLPWKPjtiWg=";
   };
 
   buildInputs = [
