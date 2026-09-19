From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olvid: 3.1.1 -> 3.3.0
Date: Sat, 19 Sep 2026 06:10:00 +0000
Message-ID: <564796.patch.2802dfbb6c83@nixpkgs.nixlore.dev>
In-Reply-To: <564796@nixpkgs.nixlore.dev>
References: <564796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564796/commits/2802dfbb6c830482aff115da2bb8aa5835eff173
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olvid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 6d38d72ff70e..8180e4ab42d2 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -62,14 +62,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "olvid";
-  version = "3.1.1";
+  version = "3.3.0";
 
   dontUnpack = true;
   dontWrapGApps = true;
 
   src = fetchurl {
     url = "https://static.olvid.io/linux/${repo}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-kdx4xUQcDvXKMvrM/9LwuiJRlfrZehxpv0rrd4H13l0=";
+    hash = "sha256-yXzSKD4tetQNVKBhMfxAzPenTJRrJKeSAogSQ75HLI4=";
   };
 
   nativeBuildInputs = [
