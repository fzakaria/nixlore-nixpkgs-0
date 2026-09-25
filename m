From: "bloominstrong" <github@mail.bloominstrong.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: 2.6.21 -> 2.6.23
Date: Fri, 25 Sep 2026 13:03:05 +0000
Message-ID: <566840.patch.3fbe37278b14@nixpkgs.nixlore.dev>
In-Reply-To: <566840@nixpkgs.nixlore.dev>
References: <566840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566840/commits/3fbe37278b147c6911e1796d51f1b5463ed95e7a
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index a61d981d53f0..3aca471c2a70 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
-  version = "2.6.21";
+  version = "2.6.23";
 
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
-    hash = "sha256-JMthheVEpHMj1nmLA9OfI2fZbyJ77pzRVD6O1Sgxmxc=";
+    hash = "sha256-QEHHCRYr7BMlq/WqjPJ6JVzEd8Y0sV7jEEEccB/ECpY=";
   };
 
   nativeBuildInputs = [
