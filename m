From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pytlv: drop myself from maintainers
Date: Fri, 23 Oct 2026 16:06:27 +0000
Message-ID: <577929.patch.025d6267fef2@nixpkgs.nixlore.dev>
In-Reply-To: <577929@nixpkgs.nixlore.dev>
References: <577929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577929/commits/025d6267fef2aeda6ec95e1bd2edd11303ade67c
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was packaged as a dependency for pysim, which I don't use anymore.
---
 pkgs/development/python-modules/pytlv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytlv/default.nix b/pkgs/development/python-modules/pytlv/default.nix
index ab8041da2c79..afbcad8fee80 100644
--- a/pkgs/development/python-modules/pytlv/default.nix
+++ b/pkgs/development/python-modules/pytlv/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "TLV (tag length lavue) data parser, especially useful for EMV tags parsing";
     homepage = "https://github.com/timgabets/pytlv";
     license = lib.licenses.lgpl2;
-    maintainers = with lib.maintainers; [ flokli ];
+    maintainers = [ ];
   };
 }
