From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-dns: 3.6.2 -> 3.6.3
Date: Wed, 09 Dec 2026 14:05:39 +0000
Message-ID: <599847.patch.95c08a5cb1ea@nixpkgs.nixlore.dev>
In-Reply-To: <599847@nixpkgs.nixlore.dev>
References: <599847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599847/commits/95c08a5cb1eae8bc12e1c0a84291ac780c08e666
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.nic.cz/knot/knot-dns/-/releases/v3.6.3

(cherry picked from commit 89b3630e790831617ac09f50106b4d04c5f3e5d5)
---
 pkgs/by-name/kn/knot-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index bc2249e772a8..4fe7dda71a44 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "knot-dns";
-  version = "3.6.2";
+  version = "3.6.3";
 
   src = fetchurl {
     url = "https://knot-dns.nic.cz/release/knot-${finalAttrs.version}.tar.xz";
-    sha256 = "2916ac117ac77d1f2341a6562e47d797493521b791b414960a382cb5bc113e21";
+    sha256 = "f757bdb6fe77c9818c503b7bdd6f7e11618cd26b4bcc00dbadb314b3b5fbfcdd";
   };
 
   outputs = [
