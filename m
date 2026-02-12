From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.8.22 -> 0.4.9.5
Date: Thu, 12 Feb 2026 17:08:55 +0000
Message-ID: <489851.patch.57d0fee540ae@nixpkgs.nixlore.dev>
In-Reply-To: <489851@nixpkgs.nixlore.dev>
References: <489851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489851/commits/57d0fee540aed49e989980cde41fe9930e014d43
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.5/ReleaseNotes

This is a minor release containing various bugfixes and new features.
The most prominent new features are the Counter Galois Onion (CGO)
encryption method (https://blog.torproject.org/introducing-cgo/) and the
Happy Families certificate scheme for relay management
(https://blog.torproject.org/happy-families/).
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 42677b5ddad5..1e15bd851875 100644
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
