From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdb: 1.4.15 -> 1.4.16
Date: Thu, 10 Dec 2026 04:18:21 +0000
Message-ID: <600145.patch.0eb1e6d987bf@nixpkgs.nixlore.dev>
In-Reply-To: <600145@nixpkgs.nixlore.dev>
References: <600145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600145/commits/0eb1e6d987bfdb904895810274e3626ed8952e65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/td/tdb/package.nix b/pkgs/by-name/td/tdb/package.nix
index 2fd5abd7460e..57ebc6da79dc 100644
--- a/pkgs/by-name/td/tdb/package.nix
+++ b/pkgs/by-name/td/tdb/package.nix
@@ -28,11 +28,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tdb";
-  version = "1.4.15";
+  version = "1.4.16";
 
   src = fetchurl {
     url = "mirror://samba/tdb/tdb-${finalAttrs.version}.tar.gz";
-    hash = "sha256-+6CdjfHxuQcq6ujniyvUPFr+8gsvbe76YzqhSjd6jdI=";
+    hash = "sha256-LgSCxMhXjwt0C/9rhJ2+igx55gHtv0+P4l8r7li5jsg=";
   };
 
   nativeBuildInputs = [
