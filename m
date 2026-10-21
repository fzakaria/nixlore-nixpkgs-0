From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-dns: 3.5.9 -> 3.5.10
Date: Wed, 21 Oct 2026 06:52:53 +0000
Message-ID: <576707.patch.e5cb5a7f009c@nixpkgs.nixlore.dev>
In-Reply-To: <576707@nixpkgs.nixlore.dev>
References: <576707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576707/commits/e5cb5a7f009c8edfcdd600e9908c67a1dae166a9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.nic.cz/knot/knot-dns/-/releases/v3.5.10
Not-cherry-picked-because: nixpkgs master is on 3.6.x already
---
 pkgs/by-name/kn/knot-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index 30a35e0badf4..36336189d453 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "knot-dns";
-  version = "3.5.9";
+  version = "3.5.10";
 
   src = fetchurl {
     url = "https://knot-dns.nic.cz/release/knot-${finalAttrs.version}.tar.xz";
-    sha256 = "2c293e428df3689102f7d23c5a0c98ac335629a40c707ab0cc9ad957181b9036";
+    sha256 = "67c45bec22b19589bb2a793911e0fba9a990c84ba18728d0098ed3c66e692aaa";
   };
 
   outputs = [
