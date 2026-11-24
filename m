From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsd: 3.27.5 -> 3.28
Date: Tue, 24 Nov 2026 13:35:00 +0000
Message-ID: <592574.patch.e8cbcbeef831@nixpkgs.nixlore.dev>
In-Reply-To: <592574@nixpkgs.nixlore.dev>
References: <592574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592574/commits/e8cbcbeef831610cf5aa35fd22bb16edd2c0a74c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 7de5ff821643..90c1cc442780 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -35,11 +35,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpsd";
-  version = "3.27.5";
+  version = "3.28";
 
   src = fetchurl {
     url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QJhz9QSEYu8axBOlGrNcqotQsxvmKzNHvuHMKZTnxkk=";
+    hash = "sha256-cveTfzbZj7NI6foEStHnKVWYLsWThgmxjk7nyeBPg/I=";
   };
 
   # TODO: render & install HTML documentation using asciidoctor
