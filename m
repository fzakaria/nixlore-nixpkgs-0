From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.8.21 -> 0.4.8.22
Date: Thu, 29 Jan 2026 10:56:16 +0000
Message-ID: <485014.patch.a625ab9d50b8@nixpkgs.nixlore.dev>
In-Reply-To: <485014@nixpkgs.nixlore.dev>
References: <485014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485014/commits/a625ab9d50b8140b6a02b4aff4765342057eac35
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.8.22/ReleaseNotes

This release contains one security fix, which has a corresponding low
severity TROVE entry:
https://gitlab.torproject.org/tpo/core/team/-/wikis/NetworkTeam/TROVE

(cherry picked from commit 3696d101eb7ee5588f14c5c6654c4d06c2d50453)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index e3691a0467b6..82718e963824 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.8.21";
+  version = "0.4.8.22";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6vb1tzCRuVV2lF6t6YgW3f980AW+/k2UcYpvdmuECQM=";
+    hash = "sha256-yIYg2SeKJ549In/2CXW4SqQTWSEfjs/2hgGZI7mSkzI=";
   };
 
   outputs = [
