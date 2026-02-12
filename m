From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.8.22 -> 0.4.9.5
Date: Thu, 12 Feb 2026 19:02:54 +0000
Message-ID: <489887.patch.9b700cda9e79@nixpkgs.nixlore.dev>
In-Reply-To: <489887@nixpkgs.nixlore.dev>
References: <489887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489887/commits/9b700cda9e79cd9b0cd4645cfcc05f5f1035b4df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.5/ReleaseNotes

This is a minor release containing various bugfixes and new features.
The most prominent new features are the Counter Galois Onion (CGO)
encryption method (https://blog.torproject.org/introducing-cgo/) and the
Happy Families certificate scheme for relay management
(https://blog.torproject.org/happy-families/).

(cherry picked from commit 57d0fee540aed49e989980cde41fe9930e014d43)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 82718e963824..5dd91b966d09 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.8.22";
+  version = "0.4.9.5";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-yIYg2SeKJ549In/2CXW4SqQTWSEfjs/2hgGZI7mSkzI=";
+    hash = "sha256-yUnC+Gs0jmSJGXb2seScF3ZVsj35cZMEm/G4zTCZ4Xk=";
   };
 
   outputs = [
