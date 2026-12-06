From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] openafs: Remove unneeded --disable-linux-d_splice-alias-extra-iput
Date: Sun, 06 Dec 2026 22:05:13 +0000
Message-ID: <598486.patch.39a7c958a219@nixpkgs.nixlore.dev>
In-Reply-To: <598486@nixpkgs.nixlore.dev>
References: <598486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598486/commits/39a7c958a2199d831aa149a3c24a58f094f2f5c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit a47e4c461dd6b3c06996310adca8bfcad484db7d)
---
 pkgs/by-name/op/openafs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index 45f8691345ac..a85073467b01 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation {
       "--with-docbook-stylesheets=${docbook_xsl}/share/xml/docbook-xsl"
       ${lib.optionalString withTsm "--enable-tivoli-tsm"}
       ${lib.optionalString (!withNcurses) "--disable-gtx"}
-      "--disable-linux-d_splice-alias-extra-iput"
     )
   ''
   + lib.optionalString withTsm ''
