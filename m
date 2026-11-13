From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.16 -> 0.4.9.17
Date: Fri, 13 Nov 2026 20:53:58 +0000
Message-ID: <587840.patch.ba7ac57317c2@nixpkgs.nixlore.dev>
In-Reply-To: <587840@nixpkgs.nixlore.dev>
References: <587840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587840/commits/ba7ac57317c2db95505816f13213b27030006737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.17/ReleaseNotes
diff: https://gitlab.torproject.org/tpo/core/tor/-/compare/tor-0.4.9.16...tor-0.4.9.17

(cherry picked from commit d7ac5a7aff843ccf84767e1cecf9d4736f0cab12)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index a4d8685037f0..9b20db262c75 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.16";
+  version = "0.4.9.17";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YYDhkxUvRSW9ylR1FoQZsqIDW5Y8PGAWKhh/huYWDkg=";
+    hash = "sha256-/zcsQe5wE1V/5bes2WyQmVCyenlZxZ/Lh8AlkWgvq+I=";
   };
 
   outputs = [
