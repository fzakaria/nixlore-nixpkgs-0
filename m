From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openbgpd: replace cvengler as openbgpd maintainer
Date: Sat, 11 Apr 2026 19:09:05 +0000
Message-ID: <509061.patch.d85d3c670144@nixpkgs.nixlore.dev>
In-Reply-To: <509061@nixpkgs.nixlore.dev>
References: <509061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509061/commits/d85d3c6701445f9ef6b25f595f88d38d98650010
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed with kloenk in a private chat.  See also #509060.
---
 pkgs/by-name/op/openbgpd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbgpd/package.nix b/pkgs/by-name/op/openbgpd/package.nix
index 910e80f2a63b..79d8f6b8b73c 100644
--- a/pkgs/by-name/op/openbgpd/package.nix
+++ b/pkgs/by-name/op/openbgpd/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     description = "Free implementation of the Border Gateway Protocol, Version 4. It allows ordinary machines to be used as routers exchanging routes with other systems speaking the BGP protocol";
     license = lib.licenses.isc;
     homepage = "http://www.openbgpd.org/";
-    maintainers = with lib.maintainers; [ kloenk ];
+    maintainers = with lib.maintainers; [ cvengler ];
     platforms = lib.platforms.linux;
   };
 }
