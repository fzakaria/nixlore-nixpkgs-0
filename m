From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: 13.0.7 -> 13.0.8
Date: Thu, 26 Nov 2026 14:35:01 +0000
Message-ID: <593659.patch.8f45743bb289@nixpkgs.nixlore.dev>
In-Reply-To: <593659@nixpkgs.nixlore.dev>
References: <593659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593659/commits/8f45743bb2897c2e49944a1f67f02a361fcc0937
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release announcement: https://blog.prosody.im/prosody-13.0.8-released/

(cherry picked from commit e17bef1656dc73e43a5e12308c7761d4253d1bf7)
---
 pkgs/by-name/pr/prosody/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
index 2a8113b7e6c0..4492fe17148a 100644
--- a/pkgs/by-name/pr/prosody/package.nix
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -38,11 +38,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prosody";
-  version = "13.0.7"; # also update communityModules
+  version = "13.0.8"; # also update communityModules
 
   src = fetchurl {
     url = "https://prosody.im/downloads/source/prosody-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9nHfPHU1xyaa/IlXnqJvwT0QBrQO9d9My3GlYBl/FRs=";
+    hash = "sha256-FNjac2njjQ7vNJFf9ECZu4QuukzFuTHK54LgL+ucYiY=";
   };
 
   # A note to all those merging automated updates: Please also update this
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   # version.
   communityModules = fetchhg {
     url = "https://hg.prosody.im/prosody-modules";
-    rev = "e80e68d68faa";
-    hash = "sha256-WYMWIlWsOywQ02gg5ywrz7G1DqnLLWLQynXHcfl2us0=";
+    rev = "e9ec93949fe0";
+    hash = "sha256-r3q8c4D8WFyor/nml+apk1pWxJuxQX9XJZ3CqLHSReE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
