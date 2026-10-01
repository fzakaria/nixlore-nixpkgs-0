From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eccodes: 2.48.0 -> 2.49.0
Date: Thu, 01 Oct 2026 01:01:11 +0000
Message-ID: <568838.patch.f763ec47e248@nixpkgs.nixlore.dev>
In-Reply-To: <568838@nixpkgs.nixlore.dev>
References: <568838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568838/commits/f763ec47e24816821c189093efb8f9bb422b88d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eccodes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/eccodes/package.nix b/pkgs/by-name/ec/eccodes/package.nix
index 3b7425f56866..4b5b6db88239 100644
--- a/pkgs/by-name/ec/eccodes/package.nix
+++ b/pkgs/by-name/ec/eccodes/package.nix
@@ -17,11 +17,11 @@
 }:
 gccStdenv.mkDerivation rec {
   pname = "eccodes";
-  version = "2.48.0";
+  version = "2.49.0";
 
   src = fetchurl {
     url = "https://confluence.ecmwf.int/download/attachments/45757960/eccodes-${version}-Source.tar.gz";
-    hash = "sha256-Yuj6XKE30TgYml/dbVsiBcicwmM44/Qoaro9ibScn5o=";
+    hash = "sha256-71VmR18Bfl/mxseUkH8KLPL8y/IMNLJaS6RSnl3EgiY=";
   };
 
   postPatch = ''
