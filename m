From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuldaq: 1.2.1 -> 1.2.2
Date: Thu, 17 Sep 2026 01:49:24 +0000
Message-ID: <564073.patch.06ee0dfd4065@nixpkgs.nixlore.dev>
In-Reply-To: <564073@nixpkgs.nixlore.dev>
References: <564073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564073/commits/06ee0dfd406594e95fa30ef04f325e2cbacf0dee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuldaq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libuldaq/package.nix b/pkgs/by-name/li/libuldaq/package.nix
index a93b5cb6f672..af0cfb45a5aa 100644
--- a/pkgs/by-name/li/libuldaq/package.nix
+++ b/pkgs/by-name/li/libuldaq/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libuldaq";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "mccdaq";
     repo = "uldaq";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-DA1mxu94z5xDpGK9OBwD02HXlOATv/slqZ4lz5GM7QM=";
+    sha256 = "sha256-+UNICbbhPk9yJIeC2w8d3q5OPrWrDFZ2cvZsbn6dNgQ=";
   };
 
   patches = [
