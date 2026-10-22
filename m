From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver_5: 5.7.8 -> 5.7.9
Date: Thu, 22 Oct 2026 08:53:46 +0000
Message-ID: <577247.patch.e9f6612521aa@nixpkgs.nixlore.dev>
In-Reply-To: <577247@nixpkgs.nixlore.dev>
References: <577247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577247/commits/e9f6612521aac7a752f1915dd35a1d7252cb0532
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some security fixes are included; details inside:
https://gitlab.nic.cz/knot/knot-resolver/-/releases/v5.7.9
---
 pkgs/by-name/kn/knot-resolver_5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver_5/package.nix b/pkgs/by-name/kn/knot-resolver_5/package.nix
index 90cb77e0a113..fd930cdc0e29 100644
--- a/pkgs/by-name/kn/knot-resolver_5/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_5/package.nix
@@ -35,11 +35,11 @@ let
 
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "knot-resolver_5";
-    version = "5.7.8";
+    version = "5.7.9";
 
     src = fetchurl {
       url = "https://knot-resolver.nic.cz/release/knot-resolver-${finalAttrs.version}.tar.xz";
-      sha256 = "e9367304b41a32e9290cb339a0f968b5c590d0453c2b1f26af79268bba08e46c";
+      sha256 = "3627332dbfc308cafad38c8e3fecb3635a283080402455901c5cfbc4bc84eb5e";
     };
 
     outputs = [
