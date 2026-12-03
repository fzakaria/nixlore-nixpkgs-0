From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] openafs: Remove unneeded --disable-linux-d_splice-alias-extra-iput
Date: Thu, 03 Dec 2026 21:05:32 +0000
Message-ID: <597211.patch.a47e4c461dd6@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/a47e4c461dd6b3c06996310adca8bfcad484db7d
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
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
