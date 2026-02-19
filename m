From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suricata: 7.0.10 -> 7.0.14
Date: Thu, 19 Feb 2026 09:37:26 +0000
Message-ID: <492025.patch.56e9f5ec4ab0@nixpkgs.nixlore.dev>
In-Reply-To: <492025@nixpkgs.nixlore.dev>
References: <492025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492025/commits/56e9f5ec4ab031cb9e115dd764947747e8589e78
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-22264 / https://github.com/NixOS/nixpkgs/issues/488124
* CVE-2026-22258 / https://github.com/NixOS/nixpkgs/issues/488120
* CVE-2026-22262 / https://github.com/NixOS/nixpkgs/issues/488122
* CVE-2026-22261 / https://github.com/NixOS/nixpkgs/issues/488118

Changes:
https://forum.suricata.io/t/suricata-8-0-3-and-7-0-14-released/
https://forum.suricata.io/t/suricata-8-0-2-and-7-0-13-released/
https://forum.suricata.io/t/suricata-8-0-1-and-7-0-12-released/
https://forum.suricata.io/t/suricata-7-0-11-released/

Not-cherry-picked-because: unstable is using the 8.x branch
---
 pkgs/by-name/su/suricata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index c6df3153bb46..dad3ad35851f 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "suricata";
-  version = "7.0.10";
+  version = "7.0.14";
 
   src = fetchurl {
     url = "https://www.openinfosecfoundation.org/download/${pname}-${version}.tar.gz";
-    hash = "sha256-GX+SXqcBvctKFaygJLBlRrACZ0zZWLWJWPKaW7IU11k=";
+    hash = "sha256-qQoUFAfHy/uFiTIxRqTwfi3vuaxy9ChGBFy+PfwazhM=";
   };
 
   nativeBuildInputs = [
