From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eccodes: 2.48.0 -> 2.50.1
Date: Mon, 12 Oct 2026 08:46:46 +0000
Message-ID: <573113.patch.6885ae303419@nixpkgs.nixlore.dev>
In-Reply-To: <573113@nixpkgs.nixlore.dev>
References: <573113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573113/commits/6885ae303419bb375b83a687b60508f7cdf4a59f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eccodes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/eccodes/package.nix b/pkgs/by-name/ec/eccodes/package.nix
index 3b7425f56866..ebe98be89090 100644
--- a/pkgs/by-name/ec/eccodes/package.nix
+++ b/pkgs/by-name/ec/eccodes/package.nix
@@ -17,11 +17,11 @@
 }:
 gccStdenv.mkDerivation rec {
   pname = "eccodes";
-  version = "2.48.0";
+  version = "2.50.1";
 
   src = fetchurl {
     url = "https://confluence.ecmwf.int/download/attachments/45757960/eccodes-${version}-Source.tar.gz";
-    hash = "sha256-Yuj6XKE30TgYml/dbVsiBcicwmM44/Qoaro9ibScn5o=";
+    hash = "sha256-y6EOIiHV+uqdoNZ0xbzJhJO63OQvvzNs19m7NCSmzik=";
   };
 
   postPatch = ''
