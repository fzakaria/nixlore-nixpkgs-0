From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: 3.5.1 -> 3.5.2
Date: Tue, 05 Aug 2025 18:02:36 +0000
Message-ID: <431232.patch.c4c0446ff9da@nixpkgs.nixlore.dev>
In-Reply-To: <431232@nixpkgs.nixlore.dev>
References: <431232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431232/commits/c4c0446ff9dadc941babc25a333104a9793b9da6
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No security fixes included.

Contains small fixes for QUIC and FIPS mode.

Changelog: https://github.com/openssl/openssl/blob/openssl-3.5/CHANGES.md#changes-between-351-and-352-5-aug-2025

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8b3454bf3f6b..4a09239b688d 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -386,8 +386,8 @@ in
   };
 
   openssl_3_5 = common {
-    version = "3.5.1";
-    hash = "sha256-UpBDsVz/pfNgd6TQr4Pz3jmYBxgdYHRB1zQZbYibZB8=";
+    version = "3.5.2";
+    hash = "sha256-xTpH5eRByTDDkoz3v2+wDl0Sm2MOCqhzsIJYZW5zRew=";
 
     patches = [
       ./3.0/nix-ssl-cert-file.patch
