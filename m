From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndisc6: 1.0.4 -> 1.0.8
Date: Thu, 18 Jun 2026 22:27:31 +0000
Message-ID: <533125.patch.a684e807feb2@nixpkgs.nixlore.dev>
In-Reply-To: <533125@nixpkgs.nixlore.dev>
References: <533125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533125/commits/a684e807feb2731daa6383707c2a7ec04cefe75b
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndisc6/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nd/ndisc6/package.nix b/pkgs/by-name/nd/ndisc6/package.nix
index 8db2d17cac31..19ebae4cff9e 100644
--- a/pkgs/by-name/nd/ndisc6/package.nix
+++ b/pkgs/by-name/nd/ndisc6/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ndisc6";
-  version = "1.0.4";
+  version = "1.0.8";
 
   src = fetchurl {
-    url = "https://www.remlab.net/files/ndisc6/archive/ndisc6-${finalAttrs.version}.tar.bz2";
-    sha256 = "07swyar1hl83zxmd7fqwb2q0c0slvrswkcfp3nz5lknrk15dmcdb";
+    url = "https://www.remlab.net/files/ndisc6/ndisc6-${finalAttrs.version}.tar.bz2";
+    sha256 = "sha256-Hy+y3BFydwqloJ05c4pE2LdTzF4uJeMGynhoL5/qC08=";
   };
 
   buildInputs = [ perl ];
