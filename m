From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.15 -> 0.4.9.16
Date: Wed, 04 Nov 2026 15:18:21 +0000
Message-ID: <583207.patch.70f72769bf47@nixpkgs.nixlore.dev>
In-Reply-To: <583207@nixpkgs.nixlore.dev>
References: <583207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583207/commits/70f72769bf47f0f1c8ac0d0cd5664149079e8dbf
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.16/ReleaseNotes
diff: https://gitlab.torproject.org/tpo/core/tor/-/compare/tor-0.4.9.15...tor-0.4.9.16
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 849b3335fcad..1cc5703a21bf 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.15";
+  version = "0.4.9.16";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-GRH1shamgU7RQ6CLvP8cbcltLKO1Bd+aIYdggKkpY/M=";
+    hash = "sha256-YYDhkxUvRSW9ylR1FoQZsqIDW5Y8PGAWKhh/huYWDkg=";
   };
 
   outputs = [
