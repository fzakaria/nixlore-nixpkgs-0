From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ansel: remove special version of libavif
Date: Fri, 08 Aug 2025 20:20:08 +0000
Message-ID: <432089.patch.e3a4e203832c@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089/commits/e3a4e203832c907d17fce059fb7d7d170f0281a1
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansel works with the current version of libavif
---
 pkgs/by-name/an/ansel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index b5701f4f5094..0b5875953d13 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation {
     lcms
     lensfun
     libaom
-    libavif_0_11
+    libavif
     libdatrie
     libde265
     libepoxy
